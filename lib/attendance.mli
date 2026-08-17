type t

val pp : Format.formatter -> t -> unit
val show : t -> string
val equal : t -> t -> Ppx_deriving_runtime.bool

type t_error = Invalid_check_in

val pp_t_error : Format.formatter -> t_error -> unit
val show_t_error : t_error -> string
val guest : t -> Customer.t option
val subscription : t -> Subscription.t
val check_in : t -> Ptime.t
val is_valid : t -> bool
val make_member : ?check_in:Ptime.t -> Subscription.t -> (t, t_error) result

val make_guest :
  ?check_in:Ptime.t -> Customer.t -> Subscription.t -> (t, t_error) result
