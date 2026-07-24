type t = int

val of_centavos : 'a -> 'a
val of_pesos : int -> int
val add : int -> int -> int
val sub : int -> int -> int
val to_string : int -> string
val pp : Format.formatter -> t -> unit
