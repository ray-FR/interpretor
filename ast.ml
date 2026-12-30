type type_t =
  | Int_t
  | Bool_t
  | String_t

module Syntax = struct
  type ident = string
  type expr =
  | Int of { value: int
           ; pos: Lexing.position }
  | Bool of { value: bool
           ; pos: Lexing.position }
  | Str of { value: ident
           ; pos: Lexing.position }
  | Var of { name: ident
           ; pos: Lexing.position }
  type instr =
  | Assign of { var : ident
              ; expr: expr
              ; pos: Lexing.position }
  and prog = instr list
end

module IR = struct
  type ident = string
  type expr =
  | Int of int
  | Bool of bool
  | Str of ident
  | Var of ident
  type instr = 
  | Assign of ident * expr
  and prog = instr list
end
