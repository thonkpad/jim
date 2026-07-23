type t = { name : string; price : int; category : category; active : bool }
and category = Food | Supplement

val name : t -> string
val price : t -> int
val category : t -> category
val active : t -> bool
