type t
and plan
and payment

val customer : t -> Customer.t
val plan : t -> plan
val start : t -> Ptime.date
val finish : t -> Ptime.date
val payment : t -> payment
val expire_date : t -> Ptime.date
val make : Customer.t -> plan -> payment -> (t, string) result
val extend : t -> int -> t
