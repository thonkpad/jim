type t = { name : string; price : Money.t; category : category; active : bool }
[@@deriving show, eq]

and category = Food | Supplement

let name t = t.name
let price t = t.price
let category t = t.category
let active t = t.active
let update_price t price = { t with price }
let flip_active t = { t with active = Bool.not (active t) }

let make ?(active = true) name price ~category =
  { name; price; category; active }
