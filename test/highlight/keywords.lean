-- Fixture: every keyword, alone, next to delimiters, and as part of a
-- longer identifier (where it must NOT be highlighted).
-- Assertion syntax: see test/highlight/run.vim.

-- ===== leanCommand =====
  import x
--@ import leanCommand
  (import) ⟨import⟩ import, [import] {import}
--@ import leanCommand 1
--@ import leanCommand 2
--@ import leanCommand 3
--@ import leanCommand 4
--@ import leanCommand 5
  Foo.import import_x ximport import' import.y import! import?
--@ Foo.import NONE
--@ import_x NONE
--@ ximport NONE
--@ import' NONE
--@ import.y NONE
--@ import! NONE
--@ import? NONE
  prelude x
--@ prelude leanCommand
  (prelude) ⟨prelude⟩ prelude, [prelude] {prelude}
--@ prelude leanCommand 1
--@ prelude leanCommand 2
--@ prelude leanCommand 3
--@ prelude leanCommand 4
--@ prelude leanCommand 5
  Foo.prelude prelude_x xprelude prelude' prelude.y prelude! prelude?
--@ Foo.prelude NONE
--@ prelude_x NONE
--@ xprelude NONE
--@ prelude' NONE
--@ prelude.y NONE
--@ prelude! NONE
--@ prelude? NONE
  export x
--@ export leanCommand
  (export) ⟨export⟩ export, [export] {export}
--@ export leanCommand 1
--@ export leanCommand 2
--@ export leanCommand 3
--@ export leanCommand 4
--@ export leanCommand 5
  Foo.export export_x xexport export' export.y export! export?
--@ Foo.export NONE
--@ export_x NONE
--@ xexport NONE
--@ export' NONE
--@ export.y NONE
--@ export! NONE
--@ export? NONE
  open x
--@ open leanCommand
  (open) ⟨open⟩ open, [open] {open}
--@ open leanCommand 1
--@ open leanCommand 2
--@ open leanCommand 3
--@ open leanCommand 4
--@ open leanCommand 5
  Foo.open open_x xopen open' open.y open! open?
--@ Foo.open NONE
--@ open_x NONE
--@ xopen NONE
--@ open' NONE
--@ open.y NONE
--@ open! NONE
--@ open? NONE
  namespace x
--@ namespace leanCommand
  (namespace) ⟨namespace⟩ namespace, [namespace] {namespace}
--@ namespace leanCommand 1
--@ namespace leanCommand 2
--@ namespace leanCommand 3
--@ namespace leanCommand 4
--@ namespace leanCommand 5
  Foo.namespace namespace_x xnamespace namespace' namespace.y namespace! namespace?
--@ Foo.namespace NONE
--@ namespace_x NONE
--@ xnamespace NONE
--@ namespace' NONE
--@ namespace.y NONE
--@ namespace! NONE
--@ namespace? NONE
  section x
--@ section leanCommand
  (section) ⟨section⟩ section, [section] {section}
--@ section leanCommand 1
--@ section leanCommand 2
--@ section leanCommand 3
--@ section leanCommand 4
--@ section leanCommand 5
  Foo.section section_x xsection section' section.y section! section?
--@ Foo.section NONE
--@ section_x NONE
--@ xsection NONE
--@ section' NONE
--@ section.y NONE
--@ section! NONE
--@ section? NONE
  end x
--@ end leanCommand
  (end) ⟨end⟩ end, [end] {end}
--@ end leanCommand 1
--@ end leanCommand 2
--@ end leanCommand 3
--@ end leanCommand 4
--@ end leanCommand 5
  Foo.end end_x xend end' end.y end! end?
--@ Foo.end NONE
--@ end_x NONE
--@ xend NONE
--@ end' NONE
--@ end.y NONE
--@ end! NONE
--@ end? NONE
  universe x
--@ universe leanCommand
  (universe) ⟨universe⟩ universe, [universe] {universe}
--@ universe leanCommand 1
--@ universe leanCommand 2
--@ universe leanCommand 3
--@ universe leanCommand 4
--@ universe leanCommand 5
  Foo.universe universe_x xuniverse universe' universe.y universe! universe?
--@ Foo.universe NONE
--@ universe_x NONE
--@ xuniverse NONE
--@ universe' NONE
--@ universe.y NONE
--@ universe! NONE
--@ universe? NONE
  variable x
--@ variable leanCommand
  (variable) ⟨variable⟩ variable, [variable] {variable}
--@ variable leanCommand 1
--@ variable leanCommand 2
--@ variable leanCommand 3
--@ variable leanCommand 4
--@ variable leanCommand 5
  Foo.variable variable_x xvariable variable' variable.y variable! variable?
--@ Foo.variable NONE
--@ variable_x NONE
--@ xvariable NONE
--@ variable' NONE
--@ variable.y NONE
--@ variable! NONE
--@ variable? NONE
  omit x
--@ omit leanCommand
  (omit) ⟨omit⟩ omit, [omit] {omit}
--@ omit leanCommand 1
--@ omit leanCommand 2
--@ omit leanCommand 3
--@ omit leanCommand 4
--@ omit leanCommand 5
  Foo.omit omit_x xomit omit' omit.y omit! omit?
--@ Foo.omit NONE
--@ omit_x NONE
--@ xomit NONE
--@ omit' NONE
--@ omit.y NONE
--@ omit! NONE
--@ omit? NONE
  include x
--@ include leanCommand
  (include) ⟨include⟩ include, [include] {include}
--@ include leanCommand 1
--@ include leanCommand 2
--@ include leanCommand 3
--@ include leanCommand 4
--@ include leanCommand 5
  Foo.include include_x xinclude include' include.y include! include?
--@ Foo.include NONE
--@ include_x NONE
--@ xinclude NONE
--@ include' NONE
--@ include.y NONE
--@ include! NONE
--@ include? NONE
  mutual x
--@ mutual leanCommand
  (mutual) ⟨mutual⟩ mutual, [mutual] {mutual}
--@ mutual leanCommand 1
--@ mutual leanCommand 2
--@ mutual leanCommand 3
--@ mutual leanCommand 4
--@ mutual leanCommand 5
  Foo.mutual mutual_x xmutual mutual' mutual.y mutual! mutual?
--@ Foo.mutual NONE
--@ mutual_x NONE
--@ xmutual NONE
--@ mutual' NONE
--@ mutual.y NONE
--@ mutual! NONE
--@ mutual? NONE
  attribute x
--@ attribute leanCommand
  (attribute) ⟨attribute⟩ attribute, [attribute] {attribute}
--@ attribute leanCommand 1
--@ attribute leanCommand 2
--@ attribute leanCommand 3
--@ attribute leanCommand 4
--@ attribute leanCommand 5
  Foo.attribute attribute_x xattribute attribute' attribute.y attribute! attribute?
--@ Foo.attribute NONE
--@ attribute_x NONE
--@ xattribute NONE
--@ attribute' NONE
--@ attribute.y NONE
--@ attribute! NONE
--@ attribute? NONE
  set_option x
--@ set_option leanCommand
  (set_option) ⟨set_option⟩ set_option, [set_option] {set_option}
--@ set_option leanCommand 1
--@ set_option leanCommand 2
--@ set_option leanCommand 3
--@ set_option leanCommand 4
--@ set_option leanCommand 5
  Foo.set_option set_option_x xset_option set_option' set_option.y set_option! set_option?
--@ Foo.set_option NONE
--@ set_option_x NONE
--@ xset_option NONE
--@ set_option' NONE
--@ set_option.y NONE
--@ set_option! NONE
--@ set_option? NONE
  deriving x
--@ deriving leanCommand
  (deriving) ⟨deriving⟩ deriving, [deriving] {deriving}
--@ deriving leanCommand 1
--@ deriving leanCommand 2
--@ deriving leanCommand 3
--@ deriving leanCommand 4
--@ deriving leanCommand 5
  Foo.deriving deriving_x xderiving deriving' deriving.y deriving! deriving?
--@ Foo.deriving NONE
--@ deriving_x NONE
--@ xderiving NONE
--@ deriving' NONE
--@ deriving.y NONE
--@ deriving! NONE
--@ deriving? NONE
  where x
--@ where leanCommand
  (where) ⟨where⟩ where, [where] {where}
--@ where leanCommand 1
--@ where leanCommand 2
--@ where leanCommand 3
--@ where leanCommand 4
--@ where leanCommand 5
  Foo.where where_x xwhere where' where.y where! where?
--@ Foo.where NONE
--@ where_x NONE
--@ xwhere NONE
--@ where' NONE
--@ where.y NONE
--@ where! NONE
--@ where? NONE
  extends x
--@ extends leanCommand
  (extends) ⟨extends⟩ extends, [extends] {extends}
--@ extends leanCommand 1
--@ extends leanCommand 2
--@ extends leanCommand 3
--@ extends leanCommand 4
--@ extends leanCommand 5
  Foo.extends extends_x xextends extends' extends.y extends! extends?
--@ Foo.extends NONE
--@ extends_x NONE
--@ xextends NONE
--@ extends' NONE
--@ extends.y NONE
--@ extends! NONE
--@ extends? NONE
  initialize x
--@ initialize leanCommand
  (initialize) ⟨initialize⟩ initialize, [initialize] {initialize}
--@ initialize leanCommand 1
--@ initialize leanCommand 2
--@ initialize leanCommand 3
--@ initialize leanCommand 4
--@ initialize leanCommand 5
  Foo.initialize initialize_x xinitialize initialize' initialize.y initialize! initialize?
--@ Foo.initialize NONE
--@ initialize_x NONE
--@ xinitialize NONE
--@ initialize' NONE
--@ initialize.y NONE
--@ initialize! NONE
--@ initialize? NONE
  builtin_initialize x
--@ builtin_initialize leanCommand
  (builtin_initialize) ⟨builtin_initialize⟩ builtin_initialize, [builtin_initialize] {builtin_initialize}
--@ builtin_initialize leanCommand 1
--@ builtin_initialize leanCommand 2
--@ builtin_initialize leanCommand 3
--@ builtin_initialize leanCommand 4
--@ builtin_initialize leanCommand 5
  Foo.builtin_initialize builtin_initialize_x xbuiltin_initialize builtin_initialize' builtin_initialize.y builtin_initialize! builtin_initialize?
--@ Foo.builtin_initialize NONE
--@ builtin_initialize_x NONE
--@ xbuiltin_initialize NONE
--@ builtin_initialize' NONE
--@ builtin_initialize.y NONE
--@ builtin_initialize! NONE
--@ builtin_initialize? NONE
  notation x
--@ notation leanCommand
  (notation) ⟨notation⟩ notation, [notation] {notation}
--@ notation leanCommand 1
--@ notation leanCommand 2
--@ notation leanCommand 3
--@ notation leanCommand 4
--@ notation leanCommand 5
  Foo.notation notation_x xnotation notation' notation.y notation! notation?
--@ Foo.notation NONE
--@ notation_x NONE
--@ xnotation NONE
--@ notation' NONE
--@ notation.y NONE
--@ notation! NONE
--@ notation? NONE
  infix x
--@ infix leanCommand
  (infix) ⟨infix⟩ infix, [infix] {infix}
--@ infix leanCommand 1
--@ infix leanCommand 2
--@ infix leanCommand 3
--@ infix leanCommand 4
--@ infix leanCommand 5
  Foo.infix infix_x xinfix infix' infix.y infix! infix?
--@ Foo.infix NONE
--@ infix_x NONE
--@ xinfix NONE
--@ infix' NONE
--@ infix.y NONE
--@ infix! NONE
--@ infix? NONE
  infixl x
--@ infixl leanCommand
  (infixl) ⟨infixl⟩ infixl, [infixl] {infixl}
--@ infixl leanCommand 1
--@ infixl leanCommand 2
--@ infixl leanCommand 3
--@ infixl leanCommand 4
--@ infixl leanCommand 5
  Foo.infixl infixl_x xinfixl infixl' infixl.y infixl! infixl?
--@ Foo.infixl NONE
--@ infixl_x NONE
--@ xinfixl NONE
--@ infixl' NONE
--@ infixl.y NONE
--@ infixl! NONE
--@ infixl? NONE
  infixr x
--@ infixr leanCommand
  (infixr) ⟨infixr⟩ infixr, [infixr] {infixr}
--@ infixr leanCommand 1
--@ infixr leanCommand 2
--@ infixr leanCommand 3
--@ infixr leanCommand 4
--@ infixr leanCommand 5
  Foo.infixr infixr_x xinfixr infixr' infixr.y infixr! infixr?
--@ Foo.infixr NONE
--@ infixr_x NONE
--@ xinfixr NONE
--@ infixr' NONE
--@ infixr.y NONE
--@ infixr! NONE
--@ infixr? NONE
  prefix x
--@ prefix leanCommand
  (prefix) ⟨prefix⟩ prefix, [prefix] {prefix}
--@ prefix leanCommand 1
--@ prefix leanCommand 2
--@ prefix leanCommand 3
--@ prefix leanCommand 4
--@ prefix leanCommand 5
  Foo.prefix prefix_x xprefix prefix' prefix.y prefix! prefix?
--@ Foo.prefix NONE
--@ prefix_x NONE
--@ xprefix NONE
--@ prefix' NONE
--@ prefix.y NONE
--@ prefix! NONE
--@ prefix? NONE
  postfix x
--@ postfix leanCommand
  (postfix) ⟨postfix⟩ postfix, [postfix] {postfix}
--@ postfix leanCommand 1
--@ postfix leanCommand 2
--@ postfix leanCommand 3
--@ postfix leanCommand 4
--@ postfix leanCommand 5
  Foo.postfix postfix_x xpostfix postfix' postfix.y postfix! postfix?
--@ Foo.postfix NONE
--@ postfix_x NONE
--@ xpostfix NONE
--@ postfix' NONE
--@ postfix.y NONE
--@ postfix! NONE
--@ postfix? NONE
  macro x
--@ macro leanCommand
  (macro) ⟨macro⟩ macro, [macro] {macro}
--@ macro leanCommand 1
--@ macro leanCommand 2
--@ macro leanCommand 3
--@ macro leanCommand 4
--@ macro leanCommand 5
  Foo.macro macro_x xmacro macro' macro.y macro! macro?
--@ Foo.macro NONE
--@ macro_x NONE
--@ xmacro NONE
--@ macro' NONE
--@ macro.y NONE
--@ macro! NONE
--@ macro? NONE
  macro_rules x
--@ macro_rules leanCommand
  (macro_rules) ⟨macro_rules⟩ macro_rules, [macro_rules] {macro_rules}
--@ macro_rules leanCommand 1
--@ macro_rules leanCommand 2
--@ macro_rules leanCommand 3
--@ macro_rules leanCommand 4
--@ macro_rules leanCommand 5
  Foo.macro_rules macro_rules_x xmacro_rules macro_rules' macro_rules.y macro_rules! macro_rules?
--@ Foo.macro_rules NONE
--@ macro_rules_x NONE
--@ xmacro_rules NONE
--@ macro_rules' NONE
--@ macro_rules.y NONE
--@ macro_rules! NONE
--@ macro_rules? NONE
  syntax x
--@ syntax leanCommand
  (syntax) ⟨syntax⟩ syntax, [syntax] {syntax}
--@ syntax leanCommand 1
--@ syntax leanCommand 2
--@ syntax leanCommand 3
--@ syntax leanCommand 4
--@ syntax leanCommand 5
  Foo.syntax syntax_x xsyntax syntax' syntax.y syntax! syntax?
--@ Foo.syntax NONE
--@ syntax_x NONE
--@ xsyntax NONE
--@ syntax' NONE
--@ syntax.y NONE
--@ syntax! NONE
--@ syntax? NONE
  elab x
--@ elab leanCommand
  (elab) ⟨elab⟩ elab, [elab] {elab}
--@ elab leanCommand 1
--@ elab leanCommand 2
--@ elab leanCommand 3
--@ elab leanCommand 4
--@ elab leanCommand 5
  Foo.elab elab_x xelab elab' elab.y elab! elab?
--@ Foo.elab NONE
--@ elab_x NONE
--@ xelab NONE
--@ elab' NONE
--@ elab.y NONE
--@ elab! NONE
--@ elab? NONE
  elab_rules x
--@ elab_rules leanCommand
  (elab_rules) ⟨elab_rules⟩ elab_rules, [elab_rules] {elab_rules}
--@ elab_rules leanCommand 1
--@ elab_rules leanCommand 2
--@ elab_rules leanCommand 3
--@ elab_rules leanCommand 4
--@ elab_rules leanCommand 5
  Foo.elab_rules elab_rules_x xelab_rules elab_rules' elab_rules.y elab_rules! elab_rules?
--@ Foo.elab_rules NONE
--@ elab_rules_x NONE
--@ xelab_rules NONE
--@ elab_rules' NONE
--@ elab_rules.y NONE
--@ elab_rules! NONE
--@ elab_rules? NONE
  declare_syntax_cat x
--@ declare_syntax_cat leanCommand
  (declare_syntax_cat) ⟨declare_syntax_cat⟩ declare_syntax_cat, [declare_syntax_cat] {declare_syntax_cat}
--@ declare_syntax_cat leanCommand 1
--@ declare_syntax_cat leanCommand 2
--@ declare_syntax_cat leanCommand 3
--@ declare_syntax_cat leanCommand 4
--@ declare_syntax_cat leanCommand 5
  Foo.declare_syntax_cat declare_syntax_cat_x xdeclare_syntax_cat declare_syntax_cat' declare_syntax_cat.y declare_syntax_cat! declare_syntax_cat?
--@ Foo.declare_syntax_cat NONE
--@ declare_syntax_cat_x NONE
--@ xdeclare_syntax_cat NONE
--@ declare_syntax_cat' NONE
--@ declare_syntax_cat.y NONE
--@ declare_syntax_cat! NONE
--@ declare_syntax_cat? NONE

-- ===== leanDecl =====
  def x
--@ def leanDecl
  (def) ⟨def⟩ def, [def] {def}
--@ def leanDecl 1
--@ def leanDecl 2
--@ def leanDecl 3
--@ def leanDecl 4
--@ def leanDecl 5
  Foo.def def_x xdef def' def.y def! def?
--@ Foo.def NONE
--@ def_x NONE
--@ xdef NONE
--@ def' NONE
--@ def.y NONE
--@ def! NONE
--@ def? NONE
  theorem x
--@ theorem leanDecl
  (theorem) ⟨theorem⟩ theorem, [theorem] {theorem}
--@ theorem leanDecl 1
--@ theorem leanDecl 2
--@ theorem leanDecl 3
--@ theorem leanDecl 4
--@ theorem leanDecl 5
  Foo.theorem theorem_x xtheorem theorem' theorem.y theorem! theorem?
--@ Foo.theorem NONE
--@ theorem_x NONE
--@ xtheorem NONE
--@ theorem' NONE
--@ theorem.y NONE
--@ theorem! NONE
--@ theorem? NONE
  lemma x
--@ lemma leanDecl
  (lemma) ⟨lemma⟩ lemma, [lemma] {lemma}
--@ lemma leanDecl 1
--@ lemma leanDecl 2
--@ lemma leanDecl 3
--@ lemma leanDecl 4
--@ lemma leanDecl 5
  Foo.lemma lemma_x xlemma lemma' lemma.y lemma! lemma?
--@ Foo.lemma NONE
--@ lemma_x NONE
--@ xlemma NONE
--@ lemma' NONE
--@ lemma.y NONE
--@ lemma! NONE
--@ lemma? NONE
  abbrev x
--@ abbrev leanDecl
  (abbrev) ⟨abbrev⟩ abbrev, [abbrev] {abbrev}
--@ abbrev leanDecl 1
--@ abbrev leanDecl 2
--@ abbrev leanDecl 3
--@ abbrev leanDecl 4
--@ abbrev leanDecl 5
  Foo.abbrev abbrev_x xabbrev abbrev' abbrev.y abbrev! abbrev?
--@ Foo.abbrev NONE
--@ abbrev_x NONE
--@ xabbrev NONE
--@ abbrev' NONE
--@ abbrev.y NONE
--@ abbrev! NONE
--@ abbrev? NONE
  axiom x
--@ axiom leanDecl
  (axiom) ⟨axiom⟩ axiom, [axiom] {axiom}
--@ axiom leanDecl 1
--@ axiom leanDecl 2
--@ axiom leanDecl 3
--@ axiom leanDecl 4
--@ axiom leanDecl 5
  Foo.axiom axiom_x xaxiom axiom' axiom.y axiom! axiom?
--@ Foo.axiom NONE
--@ axiom_x NONE
--@ xaxiom NONE
--@ axiom' NONE
--@ axiom.y NONE
--@ axiom! NONE
--@ axiom? NONE
  opaque x
--@ opaque leanDecl
  (opaque) ⟨opaque⟩ opaque, [opaque] {opaque}
--@ opaque leanDecl 1
--@ opaque leanDecl 2
--@ opaque leanDecl 3
--@ opaque leanDecl 4
--@ opaque leanDecl 5
  Foo.opaque opaque_x xopaque opaque' opaque.y opaque! opaque?
--@ Foo.opaque NONE
--@ opaque_x NONE
--@ xopaque NONE
--@ opaque' NONE
--@ opaque.y NONE
--@ opaque! NONE
--@ opaque? NONE
  example x
--@ example leanDecl
  (example) ⟨example⟩ example, [example] {example}
--@ example leanDecl 1
--@ example leanDecl 2
--@ example leanDecl 3
--@ example leanDecl 4
--@ example leanDecl 5
  Foo.example example_x xexample example' example.y example! example?
--@ Foo.example NONE
--@ example_x NONE
--@ xexample NONE
--@ example' NONE
--@ example.y NONE
--@ example! NONE
--@ example? NONE
  instance x
--@ instance leanDecl
  (instance) ⟨instance⟩ instance, [instance] {instance}
--@ instance leanDecl 1
--@ instance leanDecl 2
--@ instance leanDecl 3
--@ instance leanDecl 4
--@ instance leanDecl 5
  Foo.instance instance_x xinstance instance' instance.y instance! instance?
--@ Foo.instance NONE
--@ instance_x NONE
--@ xinstance NONE
--@ instance' NONE
--@ instance.y NONE
--@ instance! NONE
--@ instance? NONE
  structure x
--@ structure leanDecl
  (structure) ⟨structure⟩ structure, [structure] {structure}
--@ structure leanDecl 1
--@ structure leanDecl 2
--@ structure leanDecl 3
--@ structure leanDecl 4
--@ structure leanDecl 5
  Foo.structure structure_x xstructure structure' structure.y structure! structure?
--@ Foo.structure NONE
--@ structure_x NONE
--@ xstructure NONE
--@ structure' NONE
--@ structure.y NONE
--@ structure! NONE
--@ structure? NONE
  class x
--@ class leanDecl
  (class) ⟨class⟩ class, [class] {class}
--@ class leanDecl 1
--@ class leanDecl 2
--@ class leanDecl 3
--@ class leanDecl 4
--@ class leanDecl 5
  Foo.class class_x xclass class' class.y class! class?
--@ Foo.class NONE
--@ class_x NONE
--@ xclass NONE
--@ class' NONE
--@ class.y NONE
--@ class! NONE
--@ class? NONE
  inductive x
--@ inductive leanDecl
  (inductive) ⟨inductive⟩ inductive, [inductive] {inductive}
--@ inductive leanDecl 1
--@ inductive leanDecl 2
--@ inductive leanDecl 3
--@ inductive leanDecl 4
--@ inductive leanDecl 5
  Foo.inductive inductive_x xinductive inductive' inductive.y inductive! inductive?
--@ Foo.inductive NONE
--@ inductive_x NONE
--@ xinductive NONE
--@ inductive' NONE
--@ inductive.y NONE
--@ inductive! NONE
--@ inductive? NONE
  coinductive x
--@ coinductive leanDecl
  (coinductive) ⟨coinductive⟩ coinductive, [coinductive] {coinductive}
--@ coinductive leanDecl 1
--@ coinductive leanDecl 2
--@ coinductive leanDecl 3
--@ coinductive leanDecl 4
--@ coinductive leanDecl 5
  Foo.coinductive coinductive_x xcoinductive coinductive' coinductive.y coinductive! coinductive?
--@ Foo.coinductive NONE
--@ coinductive_x NONE
--@ xcoinductive NONE
--@ coinductive' NONE
--@ coinductive.y NONE
--@ coinductive! NONE
--@ coinductive? NONE

-- ===== leanModifier =====
  private x
--@ private leanModifier
  (private) ⟨private⟩ private, [private] {private}
--@ private leanModifier 1
--@ private leanModifier 2
--@ private leanModifier 3
--@ private leanModifier 4
--@ private leanModifier 5
  Foo.private private_x xprivate private' private.y private! private?
--@ Foo.private NONE
--@ private_x NONE
--@ xprivate NONE
--@ private' NONE
--@ private.y NONE
--@ private! NONE
--@ private? NONE
  protected x
--@ protected leanModifier
  (protected) ⟨protected⟩ protected, [protected] {protected}
--@ protected leanModifier 1
--@ protected leanModifier 2
--@ protected leanModifier 3
--@ protected leanModifier 4
--@ protected leanModifier 5
  Foo.protected protected_x xprotected protected' protected.y protected! protected?
--@ Foo.protected NONE
--@ protected_x NONE
--@ xprotected NONE
--@ protected' NONE
--@ protected.y NONE
--@ protected! NONE
--@ protected? NONE
  public x
--@ public leanModifier
  (public) ⟨public⟩ public, [public] {public}
--@ public leanModifier 1
--@ public leanModifier 2
--@ public leanModifier 3
--@ public leanModifier 4
--@ public leanModifier 5
  Foo.public public_x xpublic public' public.y public! public?
--@ Foo.public NONE
--@ public_x NONE
--@ xpublic NONE
--@ public' NONE
--@ public.y NONE
--@ public! NONE
--@ public? NONE
  noncomputable x
--@ noncomputable leanModifier
  (noncomputable) ⟨noncomputable⟩ noncomputable, [noncomputable] {noncomputable}
--@ noncomputable leanModifier 1
--@ noncomputable leanModifier 2
--@ noncomputable leanModifier 3
--@ noncomputable leanModifier 4
--@ noncomputable leanModifier 5
  Foo.noncomputable noncomputable_x xnoncomputable noncomputable' noncomputable.y noncomputable! noncomputable?
--@ Foo.noncomputable NONE
--@ noncomputable_x NONE
--@ xnoncomputable NONE
--@ noncomputable' NONE
--@ noncomputable.y NONE
--@ noncomputable! NONE
--@ noncomputable? NONE
  partial x
--@ partial leanModifier
  (partial) ⟨partial⟩ partial, [partial] {partial}
--@ partial leanModifier 1
--@ partial leanModifier 2
--@ partial leanModifier 3
--@ partial leanModifier 4
--@ partial leanModifier 5
  Foo.partial partial_x xpartial partial' partial.y partial! partial?
--@ Foo.partial NONE
--@ partial_x NONE
--@ xpartial NONE
--@ partial' NONE
--@ partial.y NONE
--@ partial! NONE
--@ partial? NONE
  unsafe x
--@ unsafe leanModifier
  (unsafe) ⟨unsafe⟩ unsafe, [unsafe] {unsafe}
--@ unsafe leanModifier 1
--@ unsafe leanModifier 2
--@ unsafe leanModifier 3
--@ unsafe leanModifier 4
--@ unsafe leanModifier 5
  Foo.unsafe unsafe_x xunsafe unsafe' unsafe.y unsafe! unsafe?
--@ Foo.unsafe NONE
--@ unsafe_x NONE
--@ xunsafe NONE
--@ unsafe' NONE
--@ unsafe.y NONE
--@ unsafe! NONE
--@ unsafe? NONE
  nonrec x
--@ nonrec leanModifier
  (nonrec) ⟨nonrec⟩ nonrec, [nonrec] {nonrec}
--@ nonrec leanModifier 1
--@ nonrec leanModifier 2
--@ nonrec leanModifier 3
--@ nonrec leanModifier 4
--@ nonrec leanModifier 5
  Foo.nonrec nonrec_x xnonrec nonrec' nonrec.y nonrec! nonrec?
--@ Foo.nonrec NONE
--@ nonrec_x NONE
--@ xnonrec NONE
--@ nonrec' NONE
--@ nonrec.y NONE
--@ nonrec! NONE
--@ nonrec? NONE
  scoped x
--@ scoped leanModifier
  (scoped) ⟨scoped⟩ scoped, [scoped] {scoped}
--@ scoped leanModifier 1
--@ scoped leanModifier 2
--@ scoped leanModifier 3
--@ scoped leanModifier 4
--@ scoped leanModifier 5
  Foo.scoped scoped_x xscoped scoped' scoped.y scoped! scoped?
--@ Foo.scoped NONE
--@ scoped_x NONE
--@ xscoped NONE
--@ scoped' NONE
--@ scoped.y NONE
--@ scoped! NONE
--@ scoped? NONE
  local x
--@ local leanModifier
  (local) ⟨local⟩ local, [local] {local}
--@ local leanModifier 1
--@ local leanModifier 2
--@ local leanModifier 3
--@ local leanModifier 4
--@ local leanModifier 5
  Foo.local local_x xlocal local' local.y local! local?
--@ Foo.local NONE
--@ local_x NONE
--@ xlocal NONE
--@ local' NONE
--@ local.y NONE
--@ local! NONE
--@ local? NONE
  meta x
--@ meta leanModifier
  (meta) ⟨meta⟩ meta, [meta] {meta}
--@ meta leanModifier 1
--@ meta leanModifier 2
--@ meta leanModifier 3
--@ meta leanModifier 4
--@ meta leanModifier 5
  Foo.meta meta_x xmeta meta' meta.y meta! meta?
--@ Foo.meta NONE
--@ meta_x NONE
--@ xmeta NONE
--@ meta' NONE
--@ meta.y NONE
--@ meta! NONE
--@ meta? NONE

-- ===== leanKeyword =====
  fun x
--@ fun leanKeyword
  (fun) ⟨fun⟩ fun, [fun] {fun}
--@ fun leanKeyword 1
--@ fun leanKeyword 2
--@ fun leanKeyword 3
--@ fun leanKeyword 4
--@ fun leanKeyword 5
  Foo.fun fun_x xfun fun' fun.y fun! fun?
--@ Foo.fun NONE
--@ fun_x NONE
--@ xfun NONE
--@ fun' NONE
--@ fun.y NONE
--@ fun! NONE
--@ fun? NONE
  forall x
--@ forall leanKeyword
  (forall) ⟨forall⟩ forall, [forall] {forall}
--@ forall leanKeyword 1
--@ forall leanKeyword 2
--@ forall leanKeyword 3
--@ forall leanKeyword 4
--@ forall leanKeyword 5
  Foo.forall forall_x xforall forall' forall.y forall! forall?
--@ Foo.forall NONE
--@ forall_x NONE
--@ xforall NONE
--@ forall' NONE
--@ forall.y NONE
--@ forall! NONE
--@ forall? NONE
  let x
--@ let leanKeyword
  (let) ⟨let⟩ let, [let] {let}
--@ let leanKeyword 1
--@ let leanKeyword 2
--@ let leanKeyword 3
--@ let leanKeyword 4
--@ let leanKeyword 5
  Foo.let let_x xlet let' let.y let! let?
--@ Foo.let NONE
--@ let_x NONE
--@ xlet NONE
--@ let' NONE
--@ let.y NONE
--@ let! NONE
--@ let? NONE
  have x
--@ have leanKeyword
  (have) ⟨have⟩ have, [have] {have}
--@ have leanKeyword 1
--@ have leanKeyword 2
--@ have leanKeyword 3
--@ have leanKeyword 4
--@ have leanKeyword 5
  Foo.have have_x xhave have' have.y have! have?
--@ Foo.have NONE
--@ have_x NONE
--@ xhave NONE
--@ have' NONE
--@ have.y NONE
--@ have! NONE
--@ have? NONE
  show x
--@ show leanKeyword
  (show) ⟨show⟩ show, [show] {show}
--@ show leanKeyword 1
--@ show leanKeyword 2
--@ show leanKeyword 3
--@ show leanKeyword 4
--@ show leanKeyword 5
  Foo.show show_x xshow show' show.y show! show?
--@ Foo.show NONE
--@ show_x NONE
--@ xshow NONE
--@ show' NONE
--@ show.y NONE
--@ show! NONE
--@ show? NONE
  from x
--@ from leanKeyword
  (from) ⟨from⟩ from, [from] {from}
--@ from leanKeyword 1
--@ from leanKeyword 2
--@ from leanKeyword 3
--@ from leanKeyword 4
--@ from leanKeyword 5
  Foo.from from_x xfrom from' from.y from! from?
--@ Foo.from NONE
--@ from_x NONE
--@ xfrom NONE
--@ from' NONE
--@ from.y NONE
--@ from! NONE
--@ from? NONE
  suffices x
--@ suffices leanKeyword
  (suffices) ⟨suffices⟩ suffices, [suffices] {suffices}
--@ suffices leanKeyword 1
--@ suffices leanKeyword 2
--@ suffices leanKeyword 3
--@ suffices leanKeyword 4
--@ suffices leanKeyword 5
  Foo.suffices suffices_x xsuffices suffices' suffices.y suffices! suffices?
--@ Foo.suffices NONE
--@ suffices_x NONE
--@ xsuffices NONE
--@ suffices' NONE
--@ suffices.y NONE
--@ suffices! NONE
--@ suffices? NONE
  calc x
--@ calc leanKeyword
  (calc) ⟨calc⟩ calc, [calc] {calc}
--@ calc leanKeyword 1
--@ calc leanKeyword 2
--@ calc leanKeyword 3
--@ calc leanKeyword 4
--@ calc leanKeyword 5
  Foo.calc calc_x xcalc calc' calc.y calc! calc?
--@ Foo.calc NONE
--@ calc_x NONE
--@ xcalc NONE
--@ calc' NONE
--@ calc.y NONE
--@ calc! NONE
--@ calc? NONE
  by x
--@ by leanKeyword
  (by) ⟨by⟩ by, [by] {by}
--@ by leanKeyword 1
--@ by leanKeyword 2
--@ by leanKeyword 3
--@ by leanKeyword 4
--@ by leanKeyword 5
  Foo.by by_x xby by' by.y by!
--@ Foo.by NONE
--@ by_x NONE
--@ xby NONE
--@ by' NONE
--@ by.y NONE
--@ by! NONE
  at x
--@ at leanKeyword
  (at) ⟨at⟩ at, [at] {at}
--@ at leanKeyword 1
--@ at leanKeyword 2
--@ at leanKeyword 3
--@ at leanKeyword 4
--@ at leanKeyword 5
  Foo.at at_x xat at' at.y at! at?
--@ Foo.at NONE
--@ at_x NONE
--@ xat NONE
--@ at' NONE
--@ at.y NONE
--@ at! NONE
--@ at? NONE
  in x
--@ in leanKeyword
  (in) ⟨in⟩ in, [in] {in}
--@ in leanKeyword 1
--@ in leanKeyword 2
--@ in leanKeyword 3
--@ in leanKeyword 4
--@ in leanKeyword 5
  Foo.in in_x xin in' in.y in! in?
--@ Foo.in NONE
--@ in_x NONE
--@ xin NONE
--@ in' NONE
--@ in.y NONE
--@ in! NONE
--@ in? NONE
  match x
--@ match leanKeyword
  (match) ⟨match⟩ match, [match] {match}
--@ match leanKeyword 1
--@ match leanKeyword 2
--@ match leanKeyword 3
--@ match leanKeyword 4
--@ match leanKeyword 5
  Foo.match match_x xmatch match' match.y match! match?
--@ Foo.match NONE
--@ match_x NONE
--@ xmatch NONE
--@ match' NONE
--@ match.y NONE
--@ match! NONE
--@ match? NONE
  with x
--@ with leanKeyword
  (with) ⟨with⟩ with, [with] {with}
--@ with leanKeyword 1
--@ with leanKeyword 2
--@ with leanKeyword 3
--@ with leanKeyword 4
--@ with leanKeyword 5
  Foo.with with_x xwith with' with.y with! with?
--@ Foo.with NONE
--@ with_x NONE
--@ xwith NONE
--@ with' NONE
--@ with.y NONE
--@ with! NONE
--@ with? NONE
  nomatch x
--@ nomatch leanKeyword
  (nomatch) ⟨nomatch⟩ nomatch, [nomatch] {nomatch}
--@ nomatch leanKeyword 1
--@ nomatch leanKeyword 2
--@ nomatch leanKeyword 3
--@ nomatch leanKeyword 4
--@ nomatch leanKeyword 5
  Foo.nomatch nomatch_x xnomatch nomatch' nomatch.y nomatch! nomatch?
--@ Foo.nomatch NONE
--@ nomatch_x NONE
--@ xnomatch NONE
--@ nomatch' NONE
--@ nomatch.y NONE
--@ nomatch! NONE
--@ nomatch? NONE
  nofun x
--@ nofun leanKeyword
  (nofun) ⟨nofun⟩ nofun, [nofun] {nofun}
--@ nofun leanKeyword 1
--@ nofun leanKeyword 2
--@ nofun leanKeyword 3
--@ nofun leanKeyword 4
--@ nofun leanKeyword 5
  Foo.nofun nofun_x xnofun nofun' nofun.y nofun! nofun?
--@ Foo.nofun NONE
--@ nofun_x NONE
--@ xnofun NONE
--@ nofun' NONE
--@ nofun.y NONE
--@ nofun! NONE
--@ nofun? NONE
  if x
--@ if leanKeyword
  (if) ⟨if⟩ if, [if] {if}
--@ if leanKeyword 1
--@ if leanKeyword 2
--@ if leanKeyword 3
--@ if leanKeyword 4
--@ if leanKeyword 5
  Foo.if if_x xif if' if.y if! if?
--@ Foo.if NONE
--@ if_x NONE
--@ xif NONE
--@ if' NONE
--@ if.y NONE
--@ if! NONE
--@ if? NONE
  then x
--@ then leanKeyword
  (then) ⟨then⟩ then, [then] {then}
--@ then leanKeyword 1
--@ then leanKeyword 2
--@ then leanKeyword 3
--@ then leanKeyword 4
--@ then leanKeyword 5
  Foo.then then_x xthen then' then.y then! then?
--@ Foo.then NONE
--@ then_x NONE
--@ xthen NONE
--@ then' NONE
--@ then.y NONE
--@ then! NONE
--@ then? NONE
  else x
--@ else leanKeyword
  (else) ⟨else⟩ else, [else] {else}
--@ else leanKeyword 1
--@ else leanKeyword 2
--@ else leanKeyword 3
--@ else leanKeyword 4
--@ else leanKeyword 5
  Foo.else else_x xelse else' else.y else! else?
--@ Foo.else NONE
--@ else_x NONE
--@ xelse NONE
--@ else' NONE
--@ else.y NONE
--@ else! NONE
--@ else? NONE
  do x
--@ do leanKeyword
  (do) ⟨do⟩ do, [do] {do}
--@ do leanKeyword 1
--@ do leanKeyword 2
--@ do leanKeyword 3
--@ do leanKeyword 4
--@ do leanKeyword 5
  Foo.do do_x xdo do' do.y do! do?
--@ Foo.do NONE
--@ do_x NONE
--@ xdo NONE
--@ do' NONE
--@ do.y NONE
--@ do! NONE
--@ do? NONE
  for x
--@ for leanKeyword
  (for) ⟨for⟩ for, [for] {for}
--@ for leanKeyword 1
--@ for leanKeyword 2
--@ for leanKeyword 3
--@ for leanKeyword 4
--@ for leanKeyword 5
  Foo.for for_x xfor for' for.y for! for?
--@ Foo.for NONE
--@ for_x NONE
--@ xfor NONE
--@ for' NONE
--@ for.y NONE
--@ for! NONE
--@ for? NONE
  unless x
--@ unless leanKeyword
  (unless) ⟨unless⟩ unless, [unless] {unless}
--@ unless leanKeyword 1
--@ unless leanKeyword 2
--@ unless leanKeyword 3
--@ unless leanKeyword 4
--@ unless leanKeyword 5
  Foo.unless unless_x xunless unless' unless.y unless! unless?
--@ Foo.unless NONE
--@ unless_x NONE
--@ xunless NONE
--@ unless' NONE
--@ unless.y NONE
--@ unless! NONE
--@ unless? NONE
  return x
--@ return leanKeyword
  (return) ⟨return⟩ return, [return] {return}
--@ return leanKeyword 1
--@ return leanKeyword 2
--@ return leanKeyword 3
--@ return leanKeyword 4
--@ return leanKeyword 5
  Foo.return return_x xreturn return' return.y return! return?
--@ Foo.return NONE
--@ return_x NONE
--@ xreturn NONE
--@ return' NONE
--@ return.y NONE
--@ return! NONE
--@ return? NONE
  mut x
--@ mut leanKeyword
  (mut) ⟨mut⟩ mut, [mut] {mut}
--@ mut leanKeyword 1
--@ mut leanKeyword 2
--@ mut leanKeyword 3
--@ mut leanKeyword 4
--@ mut leanKeyword 5
  Foo.mut mut_x xmut mut' mut.y mut! mut?
--@ Foo.mut NONE
--@ mut_x NONE
--@ xmut NONE
--@ mut' NONE
--@ mut.y NONE
--@ mut! NONE
--@ mut? NONE
  try x
--@ try leanKeyword
  (try) ⟨try⟩ try, [try] {try}
--@ try leanKeyword 1
--@ try leanKeyword 2
--@ try leanKeyword 3
--@ try leanKeyword 4
--@ try leanKeyword 5
  Foo.try try_x xtry try' try.y try! try?
--@ Foo.try NONE
--@ try_x NONE
--@ xtry NONE
--@ try' NONE
--@ try.y NONE
--@ try! NONE
--@ try? NONE
  catch x
--@ catch leanKeyword
  (catch) ⟨catch⟩ catch, [catch] {catch}
--@ catch leanKeyword 1
--@ catch leanKeyword 2
--@ catch leanKeyword 3
--@ catch leanKeyword 4
--@ catch leanKeyword 5
  Foo.catch catch_x xcatch catch' catch.y catch! catch?
--@ Foo.catch NONE
--@ catch_x NONE
--@ xcatch NONE
--@ catch' NONE
--@ catch.y NONE
--@ catch! NONE
--@ catch? NONE
  finally x
--@ finally leanKeyword
  (finally) ⟨finally⟩ finally, [finally] {finally}
--@ finally leanKeyword 1
--@ finally leanKeyword 2
--@ finally leanKeyword 3
--@ finally leanKeyword 4
--@ finally leanKeyword 5
  Foo.finally finally_x xfinally finally' finally.y finally! finally?
--@ Foo.finally NONE
--@ finally_x NONE
--@ xfinally NONE
--@ finally' NONE
--@ finally.y NONE
--@ finally! NONE
--@ finally? NONE
  break x
--@ break leanKeyword
  (break) ⟨break⟩ break, [break] {break}
--@ break leanKeyword 1
--@ break leanKeyword 2
--@ break leanKeyword 3
--@ break leanKeyword 4
--@ break leanKeyword 5
  Foo.break break_x xbreak break' break.y break! break?
--@ Foo.break NONE
--@ break_x NONE
--@ xbreak NONE
--@ break' NONE
--@ break.y NONE
--@ break! NONE
--@ break? NONE
  continue x
--@ continue leanKeyword
  (continue) ⟨continue⟩ continue, [continue] {continue}
--@ continue leanKeyword 1
--@ continue leanKeyword 2
--@ continue leanKeyword 3
--@ continue leanKeyword 4
--@ continue leanKeyword 5
  Foo.continue continue_x xcontinue continue' continue.y continue! continue?
--@ Foo.continue NONE
--@ continue_x NONE
--@ xcontinue NONE
--@ continue' NONE
--@ continue.y NONE
--@ continue! NONE
--@ continue? NONE
  repeat x
--@ repeat leanKeyword
  (repeat) ⟨repeat⟩ repeat, [repeat] {repeat}
--@ repeat leanKeyword 1
--@ repeat leanKeyword 2
--@ repeat leanKeyword 3
--@ repeat leanKeyword 4
--@ repeat leanKeyword 5
  Foo.repeat repeat_x xrepeat repeat' repeat.y repeat! repeat?
--@ Foo.repeat NONE
--@ repeat_x NONE
--@ xrepeat NONE
--@ repeat' NONE
--@ repeat.y NONE
--@ repeat! NONE
--@ repeat? NONE
  while x
--@ while leanKeyword
  (while) ⟨while⟩ while, [while] {while}
--@ while leanKeyword 1
--@ while leanKeyword 2
--@ while leanKeyword 3
--@ while leanKeyword 4
--@ while leanKeyword 5
  Foo.while while_x xwhile while' while.y while! while?
--@ Foo.while NONE
--@ while_x NONE
--@ xwhile NONE
--@ while' NONE
--@ while.y NONE
--@ while! NONE
--@ while? NONE
  termination_by x
--@ termination_by leanKeyword
  (termination_by) ⟨termination_by⟩ termination_by, [termination_by] {termination_by}
--@ termination_by leanKeyword 1
--@ termination_by leanKeyword 2
--@ termination_by leanKeyword 3
--@ termination_by leanKeyword 4
--@ termination_by leanKeyword 5
  Foo.termination_by termination_by_x xtermination_by termination_by' termination_by.y termination_by!
--@ Foo.termination_by NONE
--@ termination_by_x NONE
--@ xtermination_by NONE
--@ termination_by' NONE
--@ termination_by.y NONE
--@ termination_by! NONE
  decreasing_by x
--@ decreasing_by leanKeyword
  (decreasing_by) ⟨decreasing_by⟩ decreasing_by, [decreasing_by] {decreasing_by}
--@ decreasing_by leanKeyword 1
--@ decreasing_by leanKeyword 2
--@ decreasing_by leanKeyword 3
--@ decreasing_by leanKeyword 4
--@ decreasing_by leanKeyword 5
  Foo.decreasing_by decreasing_by_x xdecreasing_by decreasing_by' decreasing_by.y decreasing_by! decreasing_by?
--@ Foo.decreasing_by NONE
--@ decreasing_by_x NONE
--@ xdecreasing_by NONE
--@ decreasing_by' NONE
--@ decreasing_by.y NONE
--@ decreasing_by! NONE
--@ decreasing_by? NONE

-- ===== leanSort =====
  Type x
--@ Type leanSort
  (Type) ⟨Type⟩ Type, [Type] {Type}
--@ Type leanSort 1
--@ Type leanSort 2
--@ Type leanSort 3
--@ Type leanSort 4
--@ Type leanSort 5
  Foo.Type Type_x xType Type' Type.y Type! Type?
--@ Foo.Type NONE
--@ Type_x NONE
--@ xType NONE
--@ Type' NONE
--@ Type.y NONE
--@ Type! NONE
--@ Type? NONE
  Sort x
--@ Sort leanSort
  (Sort) ⟨Sort⟩ Sort, [Sort] {Sort}
--@ Sort leanSort 1
--@ Sort leanSort 2
--@ Sort leanSort 3
--@ Sort leanSort 4
--@ Sort leanSort 5
  Foo.Sort Sort_x xSort Sort' Sort.y Sort! Sort?
--@ Foo.Sort NONE
--@ Sort_x NONE
--@ xSort NONE
--@ Sort' NONE
--@ Sort.y NONE
--@ Sort! NONE
--@ Sort? NONE
  Prop x
--@ Prop leanSort
  (Prop) ⟨Prop⟩ Prop, [Prop] {Prop}
--@ Prop leanSort 1
--@ Prop leanSort 2
--@ Prop leanSort 3
--@ Prop leanSort 4
--@ Prop leanSort 5
  Foo.Prop Prop_x xProp Prop' Prop.y Prop! Prop?
--@ Foo.Prop NONE
--@ Prop_x NONE
--@ xProp NONE
--@ Prop' NONE
--@ Prop.y NONE
--@ Prop! NONE
--@ Prop? NONE

-- ===== leanSorry =====
  sorry x
--@ sorry leanSorry
  (sorry) ⟨sorry⟩ sorry, [sorry] {sorry}
--@ sorry leanSorry 1
--@ sorry leanSorry 2
--@ sorry leanSorry 3
--@ sorry leanSorry 4
--@ sorry leanSorry 5
  Foo.sorry sorry_x xsorry sorry' sorry.y sorry! sorry?
--@ Foo.sorry NONE
--@ sorry_x NONE
--@ xsorry NONE
--@ sorry' NONE
--@ sorry.y NONE
--@ sorry! NONE
--@ sorry? NONE
  admit x
--@ admit leanSorry
  (admit) ⟨admit⟩ admit, [admit] {admit}
--@ admit leanSorry 1
--@ admit leanSorry 2
--@ admit leanSorry 3
--@ admit leanSorry 4
--@ admit leanSorry 5
  Foo.admit admit_x xadmit admit' admit.y admit! admit?
--@ Foo.admit NONE
--@ admit_x NONE
--@ xadmit NONE
--@ admit' NONE
--@ admit.y NONE
--@ admit! NONE
--@ admit? NONE

-- ===== × and ÷ are operators, not identifier characters (as in Lean) =====
  Type×Prop Nat÷Sort Typeé
--@ Type leanSort
--@ Prop leanSort
--@ Sort leanSort
--@ Typeé NONE   Latin-1 letters are identifier characters
