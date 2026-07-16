type t

val subscription : t -> Subscription.t
val check_in : t -> Ptime.t
val is_valid : t -> bool
val make : Subscription.t -> t
