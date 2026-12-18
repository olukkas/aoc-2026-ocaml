open Base

let path = "inputs/day1.txt"

type t = (Int.t, Int.t, Int.comparator_witness) Map.t

let frequencies lst =
  List.fold
    lst
    ~init:(Map.empty (module Int))
    ~f:(fun map num ->
      Map.update map num ~f:(function
        | None -> 1
        | Some count -> count + 1))
;;

let get_top3_product ~cmp parsed =
  parsed
  |> Map.to_alist
  |> List.sort ~compare:(fun (_, v1) (_, v2) -> cmp v1 v2)
  |> (fun lst -> List.take lst 3)
  |> List.fold ~init:1 ~f:(fun acc (k, _) -> acc * k)
;;

let parse path =
  let lines = Utils.read_lines path in
  let numbers = List.map lines ~f:Int.of_string in
  frequencies numbers
;;

let part_a parsed = get_top3_product parsed ~cmp:(Fn.flip Int.compare)
let part_b parsed = get_top3_product parsed ~cmp:Int.compare
