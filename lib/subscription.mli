type t
(** The [Subscription.t] type represents a gym subscription.

    The [customer] represents the [Customer.t] that owns the subscription. A
    [plan] is a sum type denoting the length of the subscription. [start] is the
    starting date of the subscription as [Ptime.date]. [finish] is automatically
    calculated from the [plan] and [start]. [payment] is a sum type denoting the
    mode of payment.

    Instances of [Subscription.t] must be created with [Subscription.make]. *)

and plan = Daily | Weekly | Monthly | TriMonthly | SixMonth | Annual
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
val student : t -> bool
val payment : t -> payment

val find : t list -> Customer.t -> t option
(** [Subscription.find] searches for a [Customer.t] in a [Subscription.t list]
    and returns [Some] subscription owned by the customer, otherwise [None]. *)

val make :
  ?start:Ptime.date ->
  Customer.t ->
  plan:plan ->
  student:bool ->
  payment:payment ->
  (t, t_error) result
(** [Subscription.make] creates an instance of [Subscription.t].

    If [start] is omitted, it defaults to the current date. [Subscription.make]
    throws a [Error Date_out_of_range] if the computed date is out of range. *)

val extend : t -> int -> (t, t_error) result
(** [Subscription.extend] extends the [finish] date of the subscription by [n]
    days and returns [Ok Subscription.t] if successful.

    It throws [Error Cant_extend_sub] if it fails. *)
