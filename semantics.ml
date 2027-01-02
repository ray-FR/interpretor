open Ast
open Ast.IR
open Baselib

exception Error of string * Lexing.position

let rec analyze_expr env expr =
  match expr with
  | Syntax.Int n -> Int n.value, Int_t
  | Syntax.Bool b -> Bool b.value, Bool_t
  | Syntax.Str s -> Str s.value, Str_t
  | Syntax.Var v -> 
    if Env.mem v.name env then
      Var v.name, Env.find v.name env
    else
      raise (Error (Printf.sprintf "unbound variable '%s'" v.name, v.pos))

let analyze_instr env instr = 
  match instr with
  | Syntax.Assign a ->
    let ae, et = analyze_expr env a.expr in
    Assign (a.var, ae)
    , Env.add a.var et env
  | Syntax.Return r ->
     let ae, _ = analyze_expr env r.expr in
     Return ae, env


let rec analyze_block env block =
  match block with
  | [] -> []
  | instr :: rest ->
    let ai, new_env = analyze_instr env instr in
    ai :: (analyze_block new_env rest)

let analyze ast =
  analyze_block Baselib.types ast
