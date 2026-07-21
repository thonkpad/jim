type t

val pp : Format.formatter -> t -> unit
val show : t -> string
val guest : t -> Customer.t option
val subscription : t -> Subscription.t
val check_in : t -> Ptime.t
val is_valid : t -> bool
val make_member : Subscription.t -> t
val make_guest : Customer.t -> Subscription.t -> t
