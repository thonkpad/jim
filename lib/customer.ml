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

let make name phone sex guardian =
  let register_date = Ptime.to_date (Ptime_clock.now ()) in
  { name; phone; sex; guardian; register_date }
