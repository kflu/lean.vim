"""Differential corpus test for syntax/lean.vim.

A small reference lexer, following Lean's own tokenizer
(src/lean/Lean/Parser/Basic.lean: whitespace, finishCommentBlock, tokenFnAux,
charLitFnAux, rawStrLitFnAux, interpolatedStr), classifies every character of
each file as comment (C), string/char (S) or code (O). That is compared with
the per-character dump of the Vim highlighting (dump.vim). Identifiers are
also checked: a whole identifier that is one of the syntax file's keywords
must be highlighted, and no part of a longer identifier may be.

Usage: check.py SYNTAX_FILE REPORT_FILE DUMP...
"""

import collections
import multiprocessing
import re
import sys

# ----- Lean character classes (Init/Meta/Defs.lean) -----


def is_letter_like(c):
    v = ord(c)
    return ((0x3B1 <= v <= 0x3C9 and v != 0x3BB) or
            (0x391 <= v <= 0x3A9 and v not in (0x3A0, 0x3A3)) or
            0x3CA <= v <= 0x3FB or 0x1F00 <= v <= 0x1FFE or
            0x2100 <= v <= 0x214F or 0x1D49C <= v <= 0x1D59F or
            (0xC0 <= v <= 0xFF and v not in (0xD7, 0xF7)) or
            0x100 <= v <= 0x17F)


def is_subscript_alnum(c):
    v = ord(c)
    return (0x2080 <= v <= 0x2089 or 0x2090 <= v <= 0x209C or
            0x1D62 <= v <= 0x1D6A or v == 0x2C7C)


def is_ascii_alpha(c):
    return ('a' <= c <= 'z') or ('A' <= c <= 'Z')


def is_id_first(c):
    return is_ascii_alpha(c) or c == '_' or is_letter_like(c)


def is_id_rest(c):
    return (is_id_first(c) or '0' <= c <= '9' or c in "'!?" or
            is_subscript_alnum(c))


# Tokens that take an interpolated string directly, or after N arguments.
INTERP_DIRECT = {'s!', 'm!', 'f!', 'v!', 'throwError', 'dbg_trace', 'println!',
                 'reportIssue!', 'reportDbgIssue!', 'reportEMatchIssue!'}
INTERP_AFTER_BRACKET = {'trace', 'trace_goal', 'Macro.trace'}
INTERP_AFTER_ARGS = {'throwErrorAt': 1, 'throwNamedError': 1, 'logNamedError': 1,
                     'logNamedWarning': 1, 'throwNamedErrorAt': 2,
                     'logNamedErrorAt': 2, 'logNamedWarningAt': 2}
OPEN, CLOSE = '([{⟨⦃', ')]}⟩⦄'
NUMBER_RE = re.compile(r'0[xX][0-9a-fA-F]+|0[bB][01]+|0[oO][0-7]+|'
                       r'[0-9]+(?:\.[0-9]+)?(?:[eE][-+]?[0-9]+)?')
HEX = set('0123456789abcdefABCDEF')


class Lexer:
    def __init__(self, text):
        self.t = text
        self.n = len(text)
        self.cls = ['O'] * self.n
        self.interp = [False] * self.n  # inside the {code} of an interpolated string
        self.idents = []                # (start, end) of plain identifiers in code

    def mark(self, i, j, c):
        self.cls[i:j] = [c] * (j - i)

    def at(self, i):
        return self.t[i] if i < self.n else ''

    def block_comment(self, i):
        # i at "/-"; "/--" and "/-!" doc comment bodies start after 3 chars.
        t, n = self.t, self.n
        j = i + 3 if self.at(i + 2) in ('-', '!') else i + 2
        depth = 1
        while j < n:
            if t[j] == '-' and self.at(j + 1) == '/':
                depth -= 1
                j += 2
                if depth == 0:
                    return j
            elif t[j] == '/' and self.at(j + 1) == '-':
                depth += 1
                j += 2
            else:
                j += 1
        return n

    def escape(self, j):
        """j at a backslash; return index after the escape, or None."""
        c = self.at(j + 1)
        if c in ('\\', '"', "'", 'n', 't', 'r'):
            return j + 2
        if c == 'x':
            return j + 4 if all(self.at(j + k) in HEX for k in (2, 3)) else None
        if c == 'u':
            return j + 6 if all(self.at(j + k) in HEX for k in (2, 3, 4, 5)) else None
        return None

    def string(self, i, interpolated):
        t, n = self.t, self.n
        j = i + 1
        start = i
        while j < n:
            c = t[j]
            if c == '\\':
                j = min(j + 2, n)  # escapes, incl. "\{" and string gaps
            elif c == '"':
                self.mark(start, j + 1, 'S')
                return j + 1
            elif c == '{' and interpolated:
                self.mark(start, j, 'S')
                k = self.code(j + 1, in_interp=True)
                self.interp[j:min(k + 1, n)] = [True] * (min(k + 1, n) - j)
                j = k + 1
                start = j
            else:
                j += 1
        self.mark(start, n, 'S')
        return n

    def raw_string(self, i):
        m = re.compile(r'r(#*)"').match(self.t, i)
        close = '"' + m.group(1)
        k = self.t.find(close, m.end())
        j = self.n if k < 0 else k + len(close)
        self.mark(i, j, 'S')
        return j

    def char_lit(self, i):
        j = i + 1
        if self.at(j) == '\\':
            j = self.escape(j)
            if j is None:
                return None
        elif j < self.n:
            j += 1
        if self.at(j) == "'":
            self.mark(i, j + 1, 'S')
            return j + 1
        return None

    def ident(self, i):
        """i at id_first or '«'; return (end, has_escape)."""
        t, n = self.t, self.n
        j, esc = i, False
        while True:
            if self.at(j) == '«':
                k = t.find('»', j + 1)
                j = n if k < 0 else k + 1
                esc = True
            else:
                j += 1
                while j < n and is_id_rest(t[j]):
                    j += 1
            if self.at(j) == '.' and (is_id_first(self.at(j + 1)) or self.at(j + 1) == '«'):
                j += 1
                continue
            return j, esc

    def code(self, i, in_interp=False):
        """Lex code from i. In interpolation code, stop at the unmatched '}'."""
        t, n = self.t, self.n
        brace = 0
        depth = 0           # bracket depth, for counting arguments
        interp_next = False  # the next string token is interpolated
        pending = None       # (args still to skip, depth) for throwErrorAt & co

        def atom_done():
            nonlocal pending, interp_next
            if pending and depth == pending[1]:
                pending = (pending[0] - 1, pending[1])
                if pending[0] == 0:
                    pending, interp_next = None, True
                return True
            return False

        while i < n:
            c = t[i]
            if c in ' \n\t\r':
                i += 1
                continue
            if c == '-' and self.at(i + 1) == '-':
                k = t.find('\n', i)
                k = n if k < 0 else k
                self.mark(i, k, 'C')
                i = k
                continue
            if c == '/' and self.at(i + 1) == '-':
                k = self.block_comment(i)
                self.mark(i, k, 'C')
                i = k
                continue
            was_interp, interp_next = interp_next, False
            if c == '"':
                i = self.string(i, was_interp)
                continue
            if pending and depth == pending[1] and c not in OPEN:
                atom_ok = c == '`' or is_id_first(c) or c == '«' or ('0' <= c <= '9')
                if not atom_ok:
                    pending = None
            if in_interp and c == '{':
                brace += 1
            if in_interp and c == '}':
                if brace == 0:
                    return i
                brace -= 1
            if c in OPEN:
                depth += 1
                i += 1
                continue
            if c in CLOSE:
                depth = max(depth - 1, 0)
                i += 1
                if self.at(i - 1) == ']' and self.at(i) == "'":
                    i += 1  # the "]'" token (getElem with proof)
                atom_done()
                continue
            if c == '×' and self.at(i + 1) == "'":
                i += 2  # the "×'" token (PProd)
                continue
            if c == "'" and self.at(i + 1) != "'":
                k = self.char_lit(i)
                i = k if k is not None else i + 1
                continue
            if ('0' <= c <= '9'):
                m = NUMBER_RE.match(t, i)
                i = m.end()
                atom_done()
                continue
            if c == '`' and (is_id_first(self.at(i + 1)) or self.at(i + 1) == '«'):
                i, _ = self.ident(i + 1)  # name literal
                atom_done()
                continue
            if c == 'r' and re.compile(r'r#*"').match(t, i):
                i = self.raw_string(i)
                continue
            if is_id_first(c) or c == '«':
                k, esc = self.ident(i)
                word = t[i:k]
                if not esc:
                    self.idents.append((i, k))
                if word in INTERP_DIRECT:
                    interp_next = True
                elif word in INTERP_AFTER_ARGS:
                    pending = (INTERP_AFTER_ARGS[word], depth)
                elif word in INTERP_AFTER_BRACKET and self.at(k) == '[':
                    e = t.find(']', k)
                    if e >= 0:
                        k = e + 1
                        interp_next = True
                elif not atom_done():
                    pass
                i = k
                continue
            i += 1  # any other symbol character
        return n


def lean_keywords(syntax_file):
    words = set()
    for line in open(syntax_file, encoding='utf-8'):
        m = re.match(r'\s*syn keyword (\w+)\s+(.*)', line)
        if m and 'contained' not in m.group(2).split():
            words.update(w for w in m.group(2).split() if '=' not in w)
    return words


def read_dumps(paths):
    files, cur = {}, None
    for p in paths:
        with open(p, encoding='utf-8') as f:
            for line in f:
                line = line.rstrip('\n')
                if line.startswith('\x01'):
                    cur = files[line[1:]] = []
                else:
                    cur.append(line)
    return files


COARSE = {'C': 'C', 'S': 'S'}
KEYWORDISH = set('KTW')


def check_file(args):
    path, vim_lines, keywords = args
    try:
        text = open(path, encoding='utf-8-sig').read()  # Vim drops a BOM too
    except UnicodeDecodeError:
        return path, None, [('skipped: not UTF-8', 0, 0, 1)]
    lines = text.split('\n')
    if lines and lines[-1] == '':
        lines.pop()
    if len(lines) != len(vim_lines) or any(len(a) != len(b) for a, b in zip(lines, vim_lines)):
        return path, None, [('skipped: line/char count differs from Vim buffer', 0, 0, 1)]
    vim = ''.join(l + '\n' for l in vim_lines)
    lx = Lexer(text)
    lx.code(0)
    ref = lx.cls

    # (category, offset, length) of mismatching runs
    issues = []
    i, n = 0, min(len(text), len(vim))
    while i < n:
        if text[i] == '\n':
            i += 1
            continue
        r, v = ref[i], COARSE.get(vim[i], 'O')
        if r == v:
            i += 1
            continue
        cat = 'interp' if lx.interp[i] else f'{r}->{v}'
        j = i
        while j < n and (text[j] == '\n' or (COARSE.get(vim[j], 'O') == v and ref[j] == r)):
            j += 1
        issues.append((cat, i, j - i))
        i = j
    for s, e in lx.idents:
        word = text[s:e]
        got = vim[s:e]
        if any(ref[k] != 'O' for k in range(s, e)):
            continue
        if all(g == 'A' for g in got):
            continue  # inside @[...]: highlighted as a whole on purpose
        if lx.interp[s]:
            continue  # inside s!"{...}": the interpolation gap, counted above
        # `x.then`, `(e).end`: after a '.', Lean reads a keyword as a field name.
        if word in keywords and text[s - 1:s] != '.':
            if not all(g in KEYWORDISH for g in got):
                issues.append(('keyword not highlighted', s, e - s))
        elif any(g in KEYWORDISH for g in got):
            # Vim cannot put code points > 255 in 'iskeyword' and classes
            # e.g. subscripts and letter-like symbols as punctuation, so the
            # keyword in `forall₂` still matches.
            k = s + max(i for i, g in enumerate(got) if g in KEYWORDISH) + 1
            cat = ('keyword before non-Latin-1 identifier char'
                   if k < e and ord(text[k]) > 255 else 'keyword inside identifier')
            issues.append((cat, s, e - s))
    return path, text, issues


def main():
    syntax_file, report_file, *dumps = sys.argv[1:]
    keywords = lean_keywords(syntax_file)
    files = read_dumps(dumps)
    with multiprocessing.Pool() as pool:
        results = pool.map(check_file, [(p, v, keywords) for p, v in sorted(files.items())],
                           chunksize=8)

    by_cat = collections.defaultdict(list)
    for path, text, issues in results:
        for cat, off, length in issues:
            by_cat[cat].append((path, text, off, length))

    def where(path, text, off, length):
        if text is None:
            return path
        line = text.count('\n', 0, off) + 1
        bol = text.rfind('\n', 0, off) + 1
        eol = text.find('\n', off)
        eol = len(text) if eol < 0 else eol
        span_lines = text.count('\n', off, off + length)
        extra = f' (spans {span_lines + 1} lines)' if span_lines else ''
        src = text[bol:eol]
        return f'{path}:{line}:{off - bol + 1}{extra}\n    | {src}\n    | {" " * (off - bol)}^'

    nfiles = len(results)
    nlines = sum(t.count('\n') for _, t, _ in results if t)
    out = [f'corpus: {nfiles} files, {nlines} lines']
    known = {'interp', 'keyword before non-Latin-1 identifier char'}
    failing = 0
    for cat in sorted(by_cat, key=lambda c: -len(by_cat[c])):
        items = by_cat[cat]
        nf = len({p for p, *_ in items})
        tag = 'known gap' if cat in known else 'FAIL'
        if cat not in known:
            failing += len(items)
        out.append(f'\n=== {tag}: {cat}: {len(items)} occurrences in {nf} files ===')
        for it in (items[:15] if cat in known else items):  # every failure, sampled gaps
            out.append(where(*it))
    out.append(f'\ncorpus: {failing} failing occurrences'
               f' ({sum(len(v) for k, v in by_cat.items() if k in known)} known-gap occurrences)')
    with open(report_file, 'w', encoding='utf-8') as f:
        f.write('\n'.join(out) + '\n')
    # Short summary on stdout.
    print(out[0])
    for cat in sorted(by_cat, key=lambda c: -len(by_cat[c])):
        print(f"  {'known gap' if cat in known else 'FAIL'}: {cat}: {len(by_cat[cat])}"
              f" in {len({p for p, *_ in by_cat[cat]})} files")
    print(out[-1].strip())
    print(f'full report: {report_file}')
    return 1 if failing else 0


if __name__ == '__main__':
    sys.exit(main())
