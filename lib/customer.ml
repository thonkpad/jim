type sex = Male | Female

type t = {
  name : string;
  phone : string option;
  sex : sex;
  guardian : t option;
}

let name t = t.name
let phone t = t.phone
let sex t = t.sex
let guardian t = t.guardian
let make name phone sex guardian = { name; phone; sex; guardian }
