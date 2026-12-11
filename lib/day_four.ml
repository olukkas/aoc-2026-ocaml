open Utils

let path = "inputs/day4.txt"

type color =
  | Red
  | Orange
  | Yellow
  | Green
  | Blue
  | Violet
  | Unknown

type t = color list list

(* Para debug, será removido quando solucionar o problema *)
let rec print_barcode barcode =
  let rec aux = function
    | [] -> ()
    | [ x ] -> print_string @@ string_of_color x
    | x :: xs ->
      print_string @@ string_of_color x ^ " ";
      aux xs
  in
  print_string "(";
  aux barcode;
  print_endline ")"

and string_of_color = function
  | Red -> "red"
  | Orange -> "orange"
  | Yellow -> "yellow"
  | Green -> "green"
  | Blue -> "blue"
  | Violet -> "violet"
  | Unknown -> "?"
;;

let parse path =
  let lines = read_lines path in
  map lines ~f:(fun str ->
    let chars = str |> String.to_seq |> List.of_seq in
    map chars ~f:(function
      | 'r' -> Red
      | 'o' -> Orange
      | 'y' -> Yellow
      | 'g' -> Green
      | 'b' -> Blue
      | 'v' -> Violet
      | _ -> Unknown))
;;

let compatible c1 c2 =
  match c1, c2 with
  | Unknown, c -> Some c
  | c, Unknown -> Some c
  | c1, c2 when c1 = c2 -> Some c1
  | _ -> None
;;

let split_list list n =
  let rec aux acc list n =
    match list, n with
    | xs, 0 -> List.rev acc, xs
    | [], _ -> List.rev acc, []
    | x :: xs, n -> aux (x :: acc) xs (n - 1)
  in
  aux [] list n
;;

let merge_pattern pattern barcode =
  let rec aux acc p c =
    match p, c with
    | ps, [] -> Some (List.rev_append acc ps)
    | p_head :: p_tail, c_head :: c_tail ->
      let* merged = compatible p_head c_head in
      aux (merged :: acc) p_tail c_tail
    | [], _ -> None
  in
  aux [] pattern barcode
;;

let has_period barcode len =
  let rec check pattern rest =
    match rest with
    | [] -> true
    | _ ->
      let chunk, next_rest = split_list rest len in
      (match merge_pattern pattern chunk with
       | Some updated_pattern -> check updated_pattern next_rest
       | None -> false)
  in
  let pattern, rest = split_list barcode len in
  check pattern rest
;;

(* using default argumento remove necessity of an auxiliar function to increment the length*)
let rec shortest_sequence ?(len = 1) barcode =
  if has_period barcode len
  then len
  else shortest_sequence barcode ~len:(len + 1)
;;

let part_a (input : t) : int =
  fold_left input ~init:0 ~f:(fun acc barcode ->
    acc + shortest_sequence barcode)
;;

let part_b : t -> int = shortest_sequence % List.flatten
