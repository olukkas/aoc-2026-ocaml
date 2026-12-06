let day = 3

type terrain =
  | Tree
  | Ground

type t = terrain array array

let parse path =
  let lines = Utils.read_lines path in
  let rows =
    Utils.map lines ~f:(fun line ->
      let chars = line |> String.to_seq |> List.of_seq in
      let colls =
        Utils.map chars ~f:(function
          | '.' -> Ground
          | '#' -> Tree
          | _ -> failwith "unexpected input")
      in
      Array.of_list colls)
  in
  Array.of_list rows
;;

let is_tree grid heigt width (row, coll) =
  row >= 0 && row <= heigt && coll >= 0 && coll <= heigt && grid.(row).(coll) = Tree
;;

let find_candidates (row, coll) (dr, dc) =
  [ row + dr, coll + dc; row + dc, coll - dr; row + dr + dc, coll + dc - dr ]
;;

let count_from_origin grid (row, coll) heigt width =
  if grid.(row).(coll) <> Tree
  then 0
  else (
    let rec loop d acc =
      if row + d > heigt || coll + d > width
      then acc
      else (
        let candidates = find_candidates (row, coll) (0, d) in
        let all_trees = List.for_all (fun (r, c) -> grid.(r).(c) = Tree) candidates in
        let next_acc = if all_trees then acc + 1 else acc in
        loop (d + 1) next_acc)
    in
    loop 1 0)
;;

let valid_candidate (row, coll) height width =
  row >= 0 && row <= height && coll >= 0 && coll <= width
;;

let count_from_origin grid height width rotate (row, coll) =
  if not (is_tree grid height width (row, coll))
  then 0
  else (
    let rec loop dr dc acc =
      if row + dr > height
      then acc
      else if coll + dc > width
      then if rotate then acc else loop (dr + 1) 1 acc
      else (
        let candidates = find_candidates (row, coll) (dr, dc) in
        let matched = List.for_all (is_tree grid height width) candidates in
        let next_acc = if matched then acc + 1 else acc in
        loop dr (dc + 1) next_acc)
    in
    loop 0 1 0)
;;

let solve rotate grid =
  let height = Array.length grid - 1 in
  let width = Array.length grid.(0) - 1 in
  let step_from = count_from_origin grid height width (not rotate) in
  let calc_row (row, row_acc) row_arr =
    let _, row_total =
      Array.fold_left
        (fun (coll, coll_acc) _ -> coll + 1, coll_acc + step_from (row, coll))
        (0, 0)
        row_arr
    in
    row + 1, row_acc + row_total
  in
  let _, squares = Array.fold_left calc_row (0, 0) grid in
  squares
;;

let part_a = solve false
let part_b = solve true
