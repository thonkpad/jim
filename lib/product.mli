type t
and category = Food | Supplement

val name : t -> string
val price : t -> int
val category : t -> category
val active : t -> bool
val update_price : t -> int -> t
val flip_active : t -> t
val make : string -> int -> category -> bool -> t
