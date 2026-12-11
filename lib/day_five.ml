let path = "inputs/day5_example.txt"

type button =
  | Digit of int
  | Mult of int
  | Div of int
  | Replace of int * int
  | Octal
  | Backspace

type t = button list

(* helper function for debug purpose *)
let print_button btn =
  let open Printf in
  match btn with
  | Digit d -> printf "[%d]\n" d
  | Mult d -> printf "[*%d]\n" d
  | Div d -> printf "[/%d]\n" d
  | Replace (d1, d2) -> printf "[%d->%d]\n" d1 d2
  | Octal -> printf "[oct]\n"
  | Backspace -> printf "[bksp]\n"
;;

let char_to_int c = Char.(code c - code '0')

let parse path =
  let open Utils in
  path
  |> read_file
  |> String.split_on_char ' '
  |> map ~f:(fun button ->
    let btn_values = filter (get_chars button) ~f:(fun c -> c <> '[' && c <> ']') in
    match btn_values with
    | [ 'b'; 'k'; 's'; 'p' ] -> Backspace
    | [ 'o'; 'c'; 't' ] -> Octal
    | [ digit ] -> Digit (char_to_int digit)
    | [ '/'; digit ] -> Div (char_to_int digit)
    | [ d1; '-'; '>'; d2 ] -> Replace (char_to_int d1, char_to_int d2)
    | [ '*'; digit ] -> Mult (char_to_int digit)
    | _ -> failwith "invalid input")
;;

let part_a (input : t) : int = failwith "todo"
let part_b (input : t) : int = failwith "todo"
