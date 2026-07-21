type t

val guest : t -> Customer.t option
val subscription : t -> Subscription.t
val check_in : t -> Ptime.t
val is_valid : t -> bool
val make_member : Subscription.t -> Ptime.t -> t
val make_guest : Customer.t -> Subscription.t -> Ptime.t -> t
