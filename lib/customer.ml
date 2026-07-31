type t = {
  name : string;
  phone : string option;
  sex : sex;
  guardian : t option;
  register_date : Ptime.date; [@printer Util.pp_date] [@equal Util.equal_date]
}
[@@deriving show, eq]

and sex = Male | Female

type t_error = Empty_name | Circular_guardian [@@deriving show]

let name t = t.name
let phone t = t.phone
let sex t = t.sex
let guardian t = t.guardian
let register_date t = t.register_date
let is_circular t = match guardian t with Some t' -> t = t' | None -> false

let make ?(register_date = Util.today) name phone ~sex ~guardian =
  let ( let* ) = Result.bind in
  let* () = if String.is_empty name then Error Empty_name else Ok () in
  let t = { name; phone; sex; guardian; register_date } in
  if is_circular t then Error Circular_guardian else Ok t
