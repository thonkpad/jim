type t = { products : Product.t list; order_time : Ptime.t }

val pp : Format.formatter -> t -> unit
val show : t -> string
val products : t -> Product.t list
val order_time : t -> Ptime.t
val total_cost : Product.t list -> int
val make : Product.t list -> Ptime.t -> t
