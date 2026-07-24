type t = {
  name : string;
  phone : string option;
  sex : sex;
  guardian : t option;
  register_date : Ptime.date; [@printer Util.pp_date]
}
[@@deriving show]

and sex = Male | Female

let name t = t.name
let phone t = t.phone
let sex t = t.sex
let guardian t = t.guardian
let register_date t = t.register_date
let is_circular t = match guardian t with Some t' -> t = t' | None -> false

let make ?(register_date = Util.today) name phone ~sex ~guardian =
  { name; phone; sex; guardian; register_date }
