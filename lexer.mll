{
  open Parser
  exception Error of char
}

let alpha = [ 'a' - 'z' 'A' - 'Z']
let num = ['0'-'9']
let identifier = alpha (alpha | num | '-' | '_')*
let string = ('"'  (alpha | ''' | ' ' | num)* '"') | (''' (alpha | ' ' | num)* ''')

rule token = parse
| eof             { Lend }
| [ ' ' '\t' ]    { token lexbuf }
| '\n'            { Lexing.new_line lexbuf; token lexbuf }
| "true"           { Lbool (true) }
| "false"           { Lbool (false) }
| ","             { Lsc }
| "="             { Lassign }
| "return"        { Lreturn }
| num+ as n       { Lint (int_of_string n) }
| string as s     {Lstr (s)}
| identifier as i {Lvar (i)}
| _ as c          { raise (Error c) }
