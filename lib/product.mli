type t
and category = Food | Supplement

val pp : Format.formatter -> t -> unit
val show : t -> string
val pp_category : Format.formatter -> category -> unit
val show_category : category -> string
val equal : t -> t -> bool
val equal_category : category -> category -> bool
val name : t -> string
val price : t -> int
val category : t -> category
val active : t -> bool
val update_price : t -> Money.t -> t
val flip_active : t -> t
val make : ?active:bool -> string -> Money.t -> category:category -> t
