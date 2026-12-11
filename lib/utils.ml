let read_lines path = In_channel.with_open_text path In_channel.input_lines
let read_file path = In_channel.with_open_text path In_channel.input_all
let fold_left list ~init ~f = List.fold_left f init list
let map list ~f = List.map f list
let filter list ~f = List.filter f list
let ( let* ) = Option.bind

(** Compose operator equilalent to (.) in Haskell *)
let ( % ) f g x = f (g x)

let get_chars str = List.of_seq @@ String.to_seq str
