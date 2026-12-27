module Syntax = struct
  type ident = string
  type expr =
  | Int of { value: int
           ; pos: Lexing.position }
  | Bool of { value: bool
           ; pos: Lexing.position }
  | Str of { value: ident
           ; pos: Lexing.position }
end

module IR = struct
  type ident = string
  type expr =
  | Int of int
  | Bool of bool
  | Str of ident
end
