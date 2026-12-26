open Ast
open Ast.IR
open Baselib

exception Error of string * Lexing.position

let rec analyze_expr env expr =
  match expr with
  | Syntax.Int n -> Int n.value
  | Syntax.Bool b -> Bool b.value

let analyze ast =
  analyze_expr Baselib.types ast
