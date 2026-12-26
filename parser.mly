%{
  open Ast.Syntax
  let sp = Parsing.rhs_start_pos
%}

%token <int> Lint
%token <bool> Lbool
%token Lend

%start prog

%type <Ast.Syntax.expr> prog

%%

prog:
| expr Lend { $1 }
;

expr:
| Lint {
  Int { value = $1 ; pos = sp 1 }
}
| Lbool {
  Bool { value = $1 ; pos = sp 1 }
}
;
