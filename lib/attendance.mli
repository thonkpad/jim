type t

val guest : t -> Customer.t option
val subscription : t -> Subscription.t
val check_in : t -> Ptime.t
val is_valid : t -> bool
val make_member : ?check_in:Ptime.t -> Subscription.t -> t
val make_guest : ?check_in:Ptime.t -> Customer.t -> Subscription.t -> t
