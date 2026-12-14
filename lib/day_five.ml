let path = "inputs/day5.txt"

module IntSet = Set.Make (Int)

type button =
  | Digit of int
  | Mult of int
  | Div of int
  | Replace of int * int
  | Octal
  | Backspace

type t = button list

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
  match n / 8 with
  | 0 -> n
  | remaining -> (10 * to_octal remaining) + (n mod 8)
;;

let rec replace_digit number ~digit ~replacement =
  match number < 10 with
  | true when number = digit -> replacement
  | true -> number
  | false ->
    let replaced = replace_digit (number / 10) ~digit ~replacement in
    let last_digit = number mod 10 in
    if last_digit = digit
    then (10 * replaced) + replacement
    else (10 * replaced) + last_digit
;;

let press display = function
  | Octal -> to_octal display
  | Backspace -> display / 10
  | Digit n -> (display * 10) + n
  | Mult n -> display * n
  | Div n -> display / n
  | Replace (digit, replacement) -> replace_digit display ~digit ~replacement
;;

let expand_states buttons states =
  let add_next_state display state btn = IntSet.add (press display btn) state in
  IntSet.fold
    (fun display acc ->
       Utils.fold_left buttons ~init:acc ~f:(add_next_state display))
    states
    states
;;

let rec reach_within steps buttons states =
  if steps = 0
  then states
  else reach_within (steps - 1) buttons (expand_states buttons states)
;;

let part_a buttons =
  let reachable = reach_within 3 buttons (IntSet.singleton 0) in
  IntSet.fold ( + ) reachable 0
;;

let rec reachable_numbers reached buttons display =
  match display with
  | [] -> reached
  | number :: rest ->
    let reached = IntSet.add number reached in
    buttons
    |> Utils.map ~f:(press number)
    |> Utils.filter ~f:(fun n -> n <= 9999)
    |> Utils.filter ~f:(fun n -> not @@ IntSet.mem n reached)
    |> List.append rest
    |> reachable_numbers reached buttons
;;

let part_b buttons =
  let reached = reachable_numbers IntSet.empty buttons [ 0 ] in
  IntSet.fold ( + ) reached 0
;;
