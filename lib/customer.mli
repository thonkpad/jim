module Personal : sig
  type sex = Male | Female

  val pp_sex : Format.formatter -> sex -> unit
  val show_sex : sex -> string
  val equal_sex : sex -> sex -> bool

  type t

  val pp : Format.formatter -> t -> unit
  val show : t -> string
  val equal : t -> t -> bool

  type error = Empty_name

  val pp_error : Format.formatter -> error -> unit
  val show_error : error -> string

  val make :
    name:string ->
    sex:sex ->
    birthdate:Ptime.date ->
    ?photo:string ->
    unit ->
    (t, error) result

  val name : t -> string
  val sex : t -> sex
  val birthdate : t -> Ptime.date
  val photo : t -> string option
end

module Contact : sig
  type t

  val pp : Format.formatter -> t -> unit
  val show : t -> string
  val equal : t -> t -> bool

  type error = No_contact | Invalid_email | Invalid_phone

  val pp_error : Format.formatter -> error -> unit
  val show_error : error -> string
  val parse_email : string -> bool
  val make : phone:string option -> email:string option -> (t, error) result
  val phone : t -> string option
  val email : t -> string option
end

type t
(** The type for customers.

    A customer consists of their [Personal.t], [Contact.t], optional [guardian],
    and registry [register_date].

    If a customer requires a guardian, the [guardian] is another instance of
    [Customer.t].

    Instances of [Customer.t] must be created with [Customer.make]. *)

val pp : Format.formatter -> t -> unit
val show : t -> string
val equal : t -> t -> bool

type error = Circular_guardian [@@deriving show]

val personal : t -> Personal.t
(** Returns the customer's personal information. *)

val contact : t -> Contact.t
(** Returns the customer's contact information. *)

val guardian : t -> t option
(** Returns the customer's optional guardian. *)

val register_date : t -> Ptime.date
(** Returns the date on which the customer was registered. *)

val age : ?today:Ptime.date -> t -> int
(** [age ?today t] derives the customer's age from their birthdate and a given
    [Ptime.date].

    [today] defaults to [Util.today]. *)

val is_circular : t -> bool
(** [is_circular t] returns [true] if [t] directly references itself in its
    [guardian] field, and [false] otherwise. *)

val make :
  personal:Personal.t ->
  contact:Contact.t ->
  ?guardian:t ->
  ?register_date:Ptime.date ->
  unit ->
  (t, error) result
(** [make ~personal ~contact ()] creates an instance of [Customer.t].

    [register_date] defaults to [Util.today] when not specified.

    Returns [Error Circular_guardian] if [guardian] is the customer being
    created itself.

    Otherwise, returns [Ok t]. *)
