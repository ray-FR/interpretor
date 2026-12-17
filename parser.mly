%{
  open Ast.Syntax
%}

%token <int> Lint
%token Lend

%start prog

%type <Ast.Syntax.expr> prog

%%

prog:
| expr Lend { $1 }
;

expr:
| Lint {
  Int { value = $1 ; pos = Parsing.rhs_start_pos 1 }
}
;
