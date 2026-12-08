open Aoc

module type Day = sig
  type t

  (** The day number *)
  val day : int

  (** Parses the input file and returns the parsed data *)
  val parse : string -> t

  (** Computes the solution for part A *)
  val part_a : t -> int

  (** Computes the solution for part B *)
  val part_b : t -> int
end

let days : (string * (module Day)) list =
  [ "inputs/day1.txt", (module Day_one)
  ; "inputs/day2.txt", (module Day_two)
  ; "inputs/day3.txt", (module Day_three)
  ; "inputs/day4_example.txt", (module Day_four)
  ]
;;

let run_day ~path (module D : Day) =
  let parsed_input = D.parse path in
  let part_a_result = D.part_a parsed_input in
  let part_b_result = D.part_b parsed_input in
  Printf.printf "Day %d - Part A: %d\n" D.day part_a_result;
  Printf.printf "Day %d - Part B: %d\n" D.day part_b_result
;;

let parse_idx () =
  if Array.length Sys.argv < 2
  then failwith "Please provide a day index as a command line argument."
  else (
    let idx_str = Sys.argv.(1) in
    try int_of_string idx_str with
    | Failure _ -> failwith "Invalid day index. Please provide a valid integer.")
;;

let () =
  let idx = parse_idx () in
  let path, m = List.nth days (idx - 1) in
  run_day ~path m
;;
