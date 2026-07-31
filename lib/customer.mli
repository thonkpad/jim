type t = {
  name : string;
  phone : string option;
  sex : sex;
  guardian : t option;
  register_date : Ptime.date;
}

and sex = Male | Female

val pp : Format.formatter -> t -> Ppx_deriving_runtime.unit
val show : t -> Ppx_deriving_runtime.string

val pp_sex :
  Ppx_deriving_runtime.Format.formatter -> sex -> Ppx_deriving_runtime.unit

val show_sex : sex -> Ppx_deriving_runtime.string
val equal : t -> t -> bool
val equal_sex : sex -> sex -> bool

type t_error = Empty_name | Circular_guardian

val pp_t_error : Format.formatter -> t_error -> unit
val show_t_error : t_error -> string
val name : t -> string
val phone : t -> string option
val sex : t -> sex
val guardian : t -> t option
val register_date : t -> Ptime.date
val is_circular : t -> bool

val make :
  ?register_date:Ptime.date ->
  string ->
  string option ->
  sex:sex ->
  guardian:t option ->
  (t, t_error) result
