open Utils
module IntMap = Map.Make (Int)

let path = "inputs/day1.txt"

type t = int IntMap.t

let frequencies lst =
  let increment = function
    | None -> Some 1
    | Some count -> Some (count + 1)
  in
  fold_left lst ~init:IntMap.empty ~f:(fun map num ->
    IntMap.update num increment map)
;;

let get_top3_product ~cmp parsed =
  parsed
  |> IntMap.bindings
  |> List.sort (fun (_, v1) (_, v2) -> cmp v1 v2)
  |> List.take 3
  |> fold_left ~init:1 ~f:(fun acc (k, _) -> acc * k)
;;

let parse path =
  let lines = read_lines path in
  let numbers = List.map int_of_string lines in
  frequencies numbers
;;

let part_a parsed = get_top3_product parsed ~cmp:(Fun.flip Int.compare)
let part_b parsed = get_top3_product parsed ~cmp:Int.compare
