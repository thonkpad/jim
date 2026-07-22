type t
and sex = Male | Female

val pp : Format.formatter -> t -> unit
val show : t -> string
val pp_sex : Format.formatter -> sex -> unit
val show_sex : sex -> string
val equal : t -> t -> bool
val equal_sex : sex -> sex -> bool
val name : t -> string
val phone : t -> string option
val sex : t -> sex
val guardian : t -> t option
val register_date : t -> Ptime.date
val is_circular : t -> bool
val make : string -> string option -> sex -> t option -> Ptime.date -> t
