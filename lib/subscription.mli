type t
and plan = Daily | Weekly | Monthly
and payment = Free | Cash | Gcash

type t_error

val pp : Format.formatter -> t -> unit
val show : t -> string
val pp_plan : Format.formatter -> plan -> unit
val show_plan : plan -> string
val pp_payment : Format.formatter -> payment -> unit
val show_payment : payment -> string
val equal : t -> t -> bool
val equal_plan : plan -> plan -> bool
val equal_payment : payment -> payment -> bool
val customer : t -> Customer.t
val plan : t -> plan
val start : t -> Ptime.date
val finish : t -> Ptime.date
val payment : t -> payment

val make :
  ?start:Ptime.date ->
  Customer.t ->
  plan:plan ->
  payment:payment ->
  (t, t_error) result

val extend : t -> int -> (t, t_error) result
