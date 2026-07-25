type t

val pp : Format.formatter -> t -> unit
val show : t -> string
val products : t -> Product.t list
val order_time : t -> Ptime.t
val satisfied : t -> bool
val total_cost : t -> Money.t
val apply_discount : (Money.t -> Money.t) -> t -> t
val change : t -> Money.t -> Money.t
val make : ?order_time:Ptime.t -> Product.t list -> bool -> t
