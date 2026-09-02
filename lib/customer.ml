type error =
  | Empty_name
  | No_contact
  | Invalid_email
  | Invalid_phone
  | Circular_guardian
[@@deriving show]

module Personal = struct
  type sex = Male | Female [@@deriving show, eq]

  type t = {
    name : string;
    sex : sex;
    birthdate : Ptime.date; [@printer Util.pp_date] [@equal Util.equal_date]
    photo : string option;
  }
  [@@deriving show, eq]

  let make ~name ~sex ~birthdate ?photo () =
    if String.is_empty name then Error Empty_name
    else Ok { name; sex; birthdate; photo }

  let update_photo t photo = { t with photo }
  let name t = t.name
  let sex t = t.sex
  let birthdate t = t.birthdate
  let photo t = t.photo
end

module Contact = struct
  type t = { phone : string option; email : string option }
  [@@deriving show, eq]

  let parse_email email =
    let regex =
      Re.Perl.re "^[a-zA-Z0-9.$_!+-]+@[a-zA-Z0-9-]+\\.[a-z]{2,3}$" |> Re.compile
    in
    Re.execp regex email

  let parse_phone phone =
    let regex = Re.Perl.re "^(\\+63|63|0)9(0-9){9}$" |> Re.compile in
    Re.execp regex phone

  let make ~phone ~email () =
    let ( let* ) = Result.bind in
    let* () =
      if Option.is_none phone && Option.is_none email then Error No_contact
      else Ok ()
    in
    let* () =
      match email with
      | Some email when not (parse_email email) -> Error Invalid_email
      | _ -> Ok ()
    in
    let* () =
      match phone with
      | Some phone when not (parse_phone phone) -> Error Invalid_phone
      | _ -> Ok ()
    in
    Ok { phone; email }

  let phone t = t.phone
  let email t = t.email
end

type t = {
  personal : Personal.t;
  contact : Contact.t;
  guardian : t option;
  register_date : Ptime.date; [@printer Util.pp_date] [@equal Util.equal_date]
}
[@@deriving show, eq]

let personal t = t.personal
let contact t = t.contact
let guardian t = t.guardian
let register_date t = t.register_date

let age ?(today = Util.today) t =
  let by, bm, bd = Personal.birthdate (personal t) in
  let ty, tm, td = today in
  let age = ty - by in
  if (tm, td) < (bm, bd) then age - 1 else age

let is_circular t =
  match guardian t with Some guardian -> guardian = t | None -> false

let make ~personal ~contact ?guardian ?(register_date = Util.today) () =
  let t = { personal; contact; guardian; register_date } in
  if is_circular t then Error Circular_guardian else Ok t
