========
lean.vim
========

Minimal syntax highlighting for `Lean 4 <https://lean-lang.org>`_ in Vim.
Plain regex, no dependencies. Pair it with an LSP client (e.g. ``vim-lsp`` +
``lake serve``) for everything that needs real understanding of the code.


Install
=======

Needs Vim 8.0+ with ``+syntax``. Use your plugin manager of choice.

`vim-plug <https://github.com/junegunn/vim-plug>`_::

   Plug 'kflu/lean.vim'

`Vundle <https://github.com/VundleVim/Vundle.vim>`_::

   Plugin 'kflu/lean.vim'

`dein.vim <https://github.com/Shougo/dein.vim>`_::

   call dein#add('kflu/lean.vim')

`minpac <https://github.com/k-takata/minpac>`_::

   call minpac#add('kflu/lean.vim')

`Pathogen <https://github.com/tpope/vim-pathogen>`_::

   git clone https://github.com/kflu/lean.vim ~/.vim/bundle/lean.vim

Vim's built-in packages (``:help packages``)::

   git clone https://github.com/kflu/lean.vim ~/.vim/pack/plugins/start/lean.vim

Neovim users can use the same repository with `lazy.nvim
<https://github.com/folke/lazy.nvim>`_ (``{ 'kflu/lean.vim' }``) or
`packer.nvim <https://github.com/wbthomason/packer.nvim>`_
(``use 'kflu/lean.vim'``).

Make sure ``filetype plugin on`` and ``syntax on`` are set.


What you get
============

- Comments (nested and doc comments), keywords, ``Type``/``Sort``/``Prop``,
  ``@[attributes]``, ``#check``-style commands, strings, raw strings, chars,
  numbers, and common operators (``:=`` ``=>`` ``→`` ``∀`` ``⟨ ⟩`` ...).
- ``sorry`` and ``admit`` shown as warnings.
- ``-- %s`` comment settings for commenting plugins and ``gq``.

Colors come from your colorscheme; every group links to a standard one.

Not included, on purpose: indentation, unicode input, infoview, folding, and
context-aware highlighting (tactics, variables). For the last one, enable the
language server's semantic tokens (``vim-lsp``:
``let g:lsp_semantic_enabled = 1``).

Known gaps (pinned in ``test/highlight/known_gaps.lean``):

- Declaration names, ``true``/``false`` and ``«quoted names»`` are plain.
- ``{x}`` inside ``s!"..."`` is highlighted as string text.
- ``attribute [simp]`` highlights only ``attribute``.
- ``forall`` in ``forall₂`` is highlighted: Vim's ``iskeyword`` can't hold
  characters above U+00FF.


Test
====

::

   test/run.sh                  # fixture + ftplugin tests, a few seconds
   test/run.sh --corpus [DIR]   # also check every .lean file under DIR

The script exits non-zero on any failure.

Requirements
------------

- All tests: bash (3.2+), Vim 8.1+ with ``+eval +syntax``, POSIX tools.
- Corpus test: python3 (3.6+, standard library only), ``find -print0``,
  ``xargs -0 -P``, and some ``.lean`` files. Lean itself is never run.
- Not needed: network, a particular locale, or your Vim config.

Optional environment variables: ``VIM_BIN`` (default ``vim``), ``PYTHON``,
``JOBS`` (default: CPU count), ``REPORT`` (default
``$TMPDIR/lean-vim-corpus-report.txt``).

How it works
------------

Every layer runs Vim in batch mode (``vim -es``) with no vimrc, plugins,
viminfo or swap files, and ``runtimepath`` set to just this plugin plus
``$VIMRUNTIME``.

1. **Fixtures** (``test/highlight/``): ``run.vim`` opens each ``.lean``
   fixture and checks the syntax group at every asserted character (format
   below).
2. **ftplugin** (``test/ftplugin.vim``): checks filetype detection, the
   comment settings, and that switching filetype undoes them.
3. **Corpus** (``test/corpus/``):

   - ``run.sh`` collects the ``.lean`` files under ``DIR``. The default is
     your toolchain's ``src/``, found via ``lean`` on ``PATH`` or
     ``~/.elan/bin/lean``; the test is skipped if there is none.
   - ``dump.vim`` runs in parallel Vim batches and writes one class letter
     per character (comment, string, keyword, ...).
   - ``check.py`` lexes the same files with a small reference lexer that
     follows Lean's tokenizer (``Lean/Parser/Basic.lean``). It compares
     comment, string and code character by character, and checks that
     keywords are highlighted only when they stand alone.
   - Known gaps are reported but don't fail the run. Anything else fails,
     and the report lists each mismatch with file, line and column.

Fixture format
--------------

Fixtures are Lean code with assertions about the nearest code line above::

     @[simp] theorem foo : x' = 1 := by simp
   --@ @[simp] leanAttribute
   --@ theorem leanDecl
   --@ x' NONE
   --@ simp NONE 2
   --                             ^^ leanOperator

- ``--@ TOKEN GROUP [N]``: every character of the Nth (default 1st)
  occurrence of ``TOKEN`` has ``GROUP``.
- ``-- ^^ GROUP``: the columns under the carets have ``GROUP``.
- ``-- <- GROUP``: the column where ``--`` starts has ``GROUP``.

``GROUP`` is a syntax group, ``NONE``, or ``!GROUP`` (anything else).


Contribute
==========

1. Change ``syntax/``, ``ftplugin/`` or ``ftdetect/``. Keep it minimal.
2. Add fixtures for the change. ``keywords.lean`` covers every keyword;
   update ``known_gaps.lean`` if you close a gap.
3. ``test/run.sh --corpus`` must pass.
4. One fix or feature per commit.

Sources to check rules against: Lean's ``src/lean/Lean/Parser/`` (keywords,
``Basic.lean`` for lexing), vscode-lean4's ``syntaxes/lean4.json``, and
lean.nvim's ``syntax/lean.vim``.
