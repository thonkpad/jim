type t
and plan

val customer : t -> Customer.t
val plan : t -> plan
val start : t -> Ptime.date
val finish : t -> Ptime.date
val expire_date : t -> Ptime.date
val make : Customer.t -> plan -> (t, string) result
val extend : t -> int -> t
