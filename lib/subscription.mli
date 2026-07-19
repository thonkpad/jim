type t
and plan = Daily | Weekly | Monthly
and payment = Free | Cash | Gcash

type t_error

val customer : t -> Customer.t
val plan : t -> plan
val start : t -> Ptime.date
val finish : t -> Ptime.date
val payment : t -> payment
val make : Customer.t -> plan -> payment -> (t, t_error) result
val extend : t -> int -> (t, t_error) result
