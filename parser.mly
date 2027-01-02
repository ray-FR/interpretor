%{
  open Ast.Syntax
  let sp = Parsing.rhs_start_pos
%}

%token <int> Lint
%token <string> Lvar
%token <string> Lstr
%token <bool> Lbool
%token Lend Lsc Lassign Lreturn 

%start prog

%type <Ast.Syntax.prog> prog

%%

prog:
| Lend { [] }
| instr Lsc prog {$1 :: $3}
;

instr:
| Lvar Lassign expr { Assign { var = $1; expr = $3 ; pos = sp 2 } }
| Lreturn expr      { Return { expr = $2 ; pos = sp 1 } } 
;

expr:
| Lint {
  Int { value = $1 ; pos = sp 1 }
}
| Lbool {
  Bool { value = $1 ; pos = sp 1 }
}
| Lstr {
  Str { value = $1 ; pos = sp 1 }
}
| Lvar {
  Var { name = $1 ; pos = sp 1 }
}
;
