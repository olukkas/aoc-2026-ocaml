let path = "inputs/day5_example.txt"

type button =
  | Digit of int
  | Mult of int
  | Div of int
  | Replace of int * int
  | Octal
  | Backspace

type t = button list

let char_to_int c = Char.(code c - code '0')
let int_to_char i = Char.(chr (code '0' + i))

let parse path =
  let open Utils in
  path
  |> read_file
  |> String.split_on_char ' '
  |> map ~f:(fun button ->
    let btn_values =
      filter (get_chars button) ~f:(fun c -> c <> '[' && c <> ']')
    in
    match btn_values with
    | [ 'b'; 'k'; 's'; 'p' ] -> Backspace
    | [ 'o'; 'c'; 't' ] -> Octal
    | [ digit ] -> Digit (char_to_int digit)
    | [ '/'; digit ] -> Div (char_to_int digit)
    | [ d1; '-'; '>'; d2 ] -> Replace (char_to_int d1, char_to_int d2)
    | [ '*'; digit ] -> Mult (char_to_int digit)
    | _ -> failwith "invalid input")
;;

let rec to_octal n =
  match n mod 8 with
  | 0 -> n
  | remaining -> (10 * to_octal remaining) + (n mod 8)
;;

let rec replace_digit number digit replacement =
  match number < 10 with
  | true when number = digit -> replacement
  | true -> number
  | false ->
    let replaced = replace_digit (number / 10) digit replacement in
    let last_digit = number mod 10 in
    if last_digit = digit
    then (10 * replaced) + replacement
    else (10 * replaced) + last_digit
;;

let calc_display buttons =
  Utils.fold_left buttons ~init:0 ~f:(fun display -> function
    | Octal -> to_octal display
    | Backspace -> display / 10
    | Digit n -> (display * 10) + n
    | Mult n -> display * n
    | Div n -> display / n
    | Replace (a, b) -> replace_digit display a b)
;;

let part_a (input : t) : int = failwith "todo"
let part_b (input : t) : int = failwith "todo"
