type t
and sex = Male | Female

val name : t -> string
val phone : t -> string option
val sex : t -> sex
val guardian : t -> t option
val register_date : t -> Ptime.date
val make : string -> string option -> sex -> t option -> t
