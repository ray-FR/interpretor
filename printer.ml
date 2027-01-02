open Ast.IR

  let string_of_ir ast =
    let rec fmt_e = function
      | Int n       -> (string_of_int n)
      | Bool b      -> (string_of_bool b)
      | Str s       -> s
      | _ -> failwith "should not happen"

    and fmt_i = function
      | Return e      -> fmt_e e
      | _ -> ""
    and fmt_b b = "BEG\n\t" ^ (String.concat "" (List.map fmt_i b)) ^ ",\nEND"
    in fmt_b ast

