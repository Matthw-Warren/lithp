(* Micro Compilar following https://troydm.github.io/blog/2014/03/29/writing-micro-compiler-in-ocaml/ and https://bernsteinbear.com/blog/lisp/00_fundamentals/*)

type stream = {mutable chr : char list; mutable line_num: int ; chan : in_channel }

(* First, we want to read in characters. So what does this do?
*)

let read_char stm = 
  match stm.chr with
  | [] -> 
    let c = input_char stm.chan in
      if c = '\n' then let _ = stm.line_num <- stm.line_num +1 in c
      else c
  | c::rest ->
    let _ = stm.chr <- rest in c




