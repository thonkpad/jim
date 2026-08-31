module Personal : sig
  type sex = Male | Female [@@deriving show, eq]

  type t
  (** Personal information associated with a customer.

      This includes the customer's mandatory [name], [sex], [birthdate], and
      optional [photo].

      Instances of [Personal_info.t] must be created with [Personal.make]. *)

  type error = Empty_name [@@deriving show]

  val make :
    name:string ->
    sex:sex ->
    birthdate:Ptime.date ->
    ?photo:string ->
    unit ->
    (t, error) result
  (** [Personal.make ~name ~sex ~birthdate ()] creates an instance of
      [Personal.t].

      The optional [photo] represents a reference to the customer's photo.

      Returns [Error Empty_name] if [name] is an empty string.

      Otherwise, returns [Ok t]. *)

  val name : t -> string
  (** Returns the customer's name. *)

  val sex : t -> sex
  (** Returns the customer's sex. *)

  val birthdate : t -> Ptime.date
  (** Returns the customer's date of birth. *)

  val photo : t -> string option
  (** Returns the optional reference to the customer's photo. *)
end

module Contact : sig
  type t
  (** Contact information associated with a customer.

      A customer must have at least one means of contact: either a [phone]
      number, an [email] address, or both.

      Instances of [Contact.t] must be created with [Contact.make]. *)

  type error = No_contact | Invalid_email [@@deriving show]

  val make : phone:string option -> email:string option -> (t, error) result
  (** [Contact.make ~phone ~email] creates an instance of [Contact.t].

      Returns [Error No_contact] if both [phone] and [email] are [None].

      Returns [Error Invalid_email] if the supplied email address is invalid.

      Otherwise, returns [Ok t]. *)

  val phone : t -> string option
  (** Returns the customer's optional phone number. *)

  val email : t -> string option
  (** Returns the customer's optional email address. *)
end

type t
(** The type for customers.

    A customer consists of their [Personal.t], [Contact.t], optional [guardian],
    and registry [register_date].

    If a customer requires a guardian, the [guardian] is another instance of
    [Customer.t].

    Instances of [Customer.t] must be created with [Customer.make]. *)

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
