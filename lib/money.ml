type t = int

let of_centavos x = x
let of_pesos p = p * 100
let add = ( + )
let sub = ( - )
let equal = ( = )
let to_string c = Printf.sprintf "?%d.%02d" (c / 100) (abs (c mod 100))
let pp fmt t = Format.fprintf fmt "%s" (to_string t)
