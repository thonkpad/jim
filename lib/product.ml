type t = { name : string; price : int; category : category; active : bool }
and category = Food | Supplement

let name t = t.name
let price t = t.price
let category t = t.category
let active t = t.active
