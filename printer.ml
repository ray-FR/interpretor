open Ast.IR

let fmt_value = function
  | Int n -> string_of_int n

let print_value v = Printf.printf "%s\n" (fmt_value v)
