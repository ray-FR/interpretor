open Ast.IR
open Baselib

let rec eval_expr env expr =
  match expr with
  | Int n  -> Int n
  | Bool n  -> Bool n 
  | Str n -> Str n

let eval ir =
  eval_expr Baselib.builtins ir
