open Ast

module Env = Map.Make(String)

let types = Env.empty

let builtins = Env.empty
