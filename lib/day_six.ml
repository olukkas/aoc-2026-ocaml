open Utils
module IMap = Map.Make (Int)
module Iset = Set.Make (Int)

let path = "inputs/day6.txt"

type t = Iset.t IMap.t

let add_edge u v graph =
  let add_one a b g =
    let neighbors = IMap.find_opt a g |> Option.value ~default:Iset.empty in
    IMap.add a (Iset.add b neighbors) g
  in
  graph |> add_one u v |> add_one v u
;;

let parse_line line =
  match String.split_on_char '-' line with
  | [ first; rest ] ->
    let node = int_of_string first in
    let neighbors =
      String.split_on_char ',' rest |> map ~f:(int_of_string % String.trim)
    in
    node, neighbors
  | _ -> failwith "input inválido"
;;

let parse path =
  let lines = read_lines path in
  fold_left lines ~init:IMap.empty ~f:(fun graph line ->
    let node, neighbors = parse_line line in
    fold_left neighbors ~init:graph ~f:(fun g n -> add_edge node n g))
;;

let find_border graph =
  IMap.fold
    (fun node neighbors acc ->
       if Iset.cardinal neighbors < 4 then Iset.add node acc else acc)
    graph
    Iset.empty
;;

let peel_layer graph border =
  let remaining = Iset.fold IMap.remove border graph in
  IMap.map (fun neighbors -> Iset.diff neighbors border) remaining
;;

let rec part_a graph =
  if IMap.cardinal graph = 1
  then (
    let center_id, _ = IMap.choose graph in
    center_id)
  else (
    let border = find_border graph in
    let next_graph = peel_layer graph border in
    part_a next_graph)
;;

let manhattan (x1, y1) (x2, y2) = abs (x1 - x2) + abs (y1 - y2)

let minimum_steps graph ~from_node ~to_node =
  let rec bfs queue visited =
    match queue with
    | [] -> None
    | (node, dist) :: rest ->
      if node = to_node
      then Some dist
      else if Iset.mem node visited
      then bfs rest visited
      else (
        let visited = Iset.add node visited in
        let neighbors =
          IMap.find_opt node graph
          |> Option.value ~default:Iset.empty
          |> Iset.elements
        in
        let next_items = map neighbors ~f:(fun n -> n, dist + 1) in
        bfs (rest @ next_items) visited)
  in
  bfs [ from_node, 0 ] Iset.empty
;;

let try_triangulate id graph ~known ~min_coord ~max_coord =
  let distances =
    map known ~f:(fun (known_id, known_pos) ->
      match minimum_steps graph ~from_node:known_id ~to_node:id with
      | Some steps -> known_pos, steps
      | None -> failwith "unknown node")
  in
  let matches = ref [] in
  for x = min_coord to max_coord do
    for y = min_coord to max_coord do
      let candidates = x, y in
      let ok =
        for_all distances ~f:(fun (known_pos, expected_dist) ->
          manhattan candidates known_pos = expected_dist)
      in
      if ok then matches := candidates :: !matches
    done
  done;
  match !matches with
  | [ unique_pos ] -> Some unique_pos
  | _ -> None
;;

let rec triangulate_one candidate_id graph ~known ~min_coord ~max_coord =
  match try_triangulate candidate_id graph ~known ~min_coord ~max_coord with
  | Some pos -> candidate_id, pos
  | None ->
    triangulate_one (candidate_id + 1) graph ~known ~min_coord ~max_coord
;;

let rec triangulate target_id graph ~known ~min_coord ~max_coord =
  match try_triangulate target_id graph ~known ~min_coord ~max_coord with
  | Some pos -> pos
  | None ->
    let last_id, _ = List.hd known in
    let next_known =
      triangulate_one (last_id + 1) graph ~known ~min_coord ~max_coord
    in
    triangulate
      target_id
      graph
      ~known:(next_known :: known)
      ~min_coord
      ~max_coord
;;

let part_b graph =
  let known = [ 3, (56, 35); 2, (29, 59); 1, (47, 30) ] in
  let x, y = triangulate 2026 graph ~known ~min_coord:0 ~max_coord:120 in
  int_of_string @@ Printf.sprintf "%d%d" x y
;;
