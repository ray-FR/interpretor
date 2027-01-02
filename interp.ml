open Ast
open Ast.IR
open Baselib

let rec eval_expr env expr =
  match expr with
  | Int n  -> Int n
  | Bool b -> Bool b
  | Str s  -> Str s
  | Var v  -> Env.find v env


let eval_instr env instr =
  match instr with
  | Assign (v, e) ->
      let value = eval_expr env e in
      Assign(v, e)
      , Env.add v value env
  | Return r ->
      let value = eval_expr env r in
      Return value, env 


let rec eval_instr_block env = function
  | [] -> []
  | instr :: rest ->
      let instr, env' = eval_instr env instr in
      instr :: eval_instr_block env' rest

let eval ir =
  eval_instr_block Baselib.builtins ir
