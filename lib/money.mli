type t = int

val of_centavos : 'a -> 'a
val of_pesos : t -> t
val add : t -> t -> t
val sub : t -> t -> t
val equal : t -> t -> bool
val to_string : t -> string
val pp : Format.formatter -> t -> unit
