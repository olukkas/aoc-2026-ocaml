let path = "inputs/day2.txt"

type color =
  | Red
  | Orange
  | Yellow
  | Green
  | Blue
  | Violet

type t = color list

let parse path =
  let input = Utils.read_file path in
  let colors =
    String.fold_right
      (fun c acc ->
         match c with
         | 'r' -> Red :: acc
         | 'o' -> Orange :: acc
         | 'y' -> Yellow :: acc
         | 'g' -> Green :: acc
         | 'b' -> Blue :: acc
         | 'v' -> Violet :: acc
         | _ -> acc)
      input
      []
  in
  colors
;;

let int_of_color c =
  match c with
  | Red -> 0
  | Orange -> 1
  | Yellow -> 2
  | Green -> 3
  | Blue -> 4
  | Violet -> 5
;;

let calculate_distance c1 c2 =
  let i1 = int_of_color c1 in
  let i2 = int_of_color c2 in
  let diff = (((i2 - i1) mod 6) + 6) mod 6 in
  if diff = 0 then 6 else diff
;;

let part_a input =
  let sum, _ =
    Utils.fold_left input ~init:(0, Red) ~f:(fun (count, current_color) color ->
      let distance = calculate_distance current_color color in
      count + distance, color)
  in
  sum
;;

let part_b input =
  let sorted =
    List.sort
      (fun c1 c2 ->
         let dist1 = calculate_distance Red c1 in
         let dist2 = calculate_distance Red c2 in
         compare dist2 dist1)
      input
  in
  part_a sorted
;;
