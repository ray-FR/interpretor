open Ast.IR

  let string_of_ir ast =
    let rec fmt_e = function
      | Int n       -> (string_of_int n)
      | Bool b      -> (string_of_bool b)
      | Str s       -> s
      | Var v       -> "Var \"" ^ v ^ "\""

    and fmt_i = function
      | Assign (v, e) -> "\"" ^ v ^ "\" is " ^ (fmt_e e) ^ ","
    and fmt_b b = "[\n" ^ (String.concat "\n" (List.map fmt_i b)) ^ "\n]"
    in fmt_b ast

