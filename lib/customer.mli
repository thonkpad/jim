type t
(** The type for customers.

    A customer is a record with a mandatory [name], an optional [phone] number,
    their [sex], and the date of their registry [register_date].

    Additionally, if the customer is a minor an adult [guardian] must be
    specified which is another instance of [Customer.t].

    Instances of [Customer.t] must be created with [Customer.make]. *)

and sex = Male | Female

val pp : Format.formatter -> t -> Ppx_deriving_runtime.unit
val show : t -> Ppx_deriving_runtime.string

val pp_sex :
  Ppx_deriving_runtime.Format.formatter -> sex -> Ppx_deriving_runtime.unit

val show_sex : sex -> Ppx_deriving_runtime.string
val equal : t -> t -> bool
val equal_sex : sex -> sex -> bool

type t_error = Empty_name | Circular_guardian | No_contact | Invalid_email

val pp_t_error : Format.formatter -> t_error -> unit
val show_t_error : t_error -> string
val name : t -> string
val phone : t -> string option
val email : t -> string option
val sex : t -> sex
val guardian : t -> t option
val register_date : t -> Ptime.date
val birthdate : t -> Ptime.date

val age : ?today:Ptime.date -> t -> int
(** Derives the age of the customer their [birthdate] and a given [Ptime.date]
    that defaults to [Util.today]. *)

val parse_email : string -> bool
(** [parse_email email] returns [true] if [email] is a valid email address, or
    [false] otherwise. *)

val is_circular : t -> bool
(** Returns [true] if the [Customer.t] instance references itself in the
    [guardian] field. *)

val make :
  ?register_date:Ptime.date ->
  string ->
  string option ->
  string option ->
  sex:sex ->
  guardian:t option ->
  Ptime.date ->
  (t, t_error) result

(** [Customer.make] creates an instance of [Customer.t].

    If no date is specified, [register_date] defaults to today.

    If [name] is an empty string, the function throws [Error Empty_name].

    Returns [Error No_contact] if both [phone] and [email] are [None].

    Returns [Error Circular_guardian] when [guardian] is the person being
    created itself.

    Otherwise, returns [Ok t]. *)
