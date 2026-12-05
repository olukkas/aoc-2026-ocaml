let read_lines path = In_channel.with_open_text path In_channel.input_lines
let fold_left list ~init ~f = List.fold_left f init list
