(* files functions*)
let read_lines path = In_channel.with_open_text path In_channel.input_lines
let read_file path = In_channel.with_open_text path In_channel.input_all

(* list functions *)
let fold_left list ~init ~f = List.fold_left f init list
let map list ~f = List.map f list
let filter list ~f = List.filter f list
let for_all list ~f = List.for_all f list
let get_chars str = List.of_seq @@ String.to_seq str

(* char functions *)
let char_to_int c = Char.(code c - code '0')
let int_to_char i = Char.(chr (code '0' + i))

(* operators *)
let ( let* ) = Option.bind

(** Compose operator equilalent to (.) in Haskell *)
let ( % ) f g x = f (g x)
