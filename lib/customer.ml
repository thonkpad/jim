(* TODO: Refactor [Customer.t] into a composite record type. *)
module Personal = struct
  type sex = Male | Female [@@deriving show, eq]

  type t = {
    name : string;
    sex : sex;
    birthdate : Ptime.date; [@printer Util.pp_date] [@equal Util.equal_date]
    photo : string option;
  }
  [@@deriving show, eq]

  type error = Empty_name [@@deriving show]

  let make ~name ~sex ~birthdate ?photo () =
    if String.is_empty name then Error Empty_name
    else Ok { name; sex; birthdate; photo }

  let name t = t.name
  let sex t = t.sex
  let birthdate t = t.birthdate
  let photo t = t.photo
end

module Contact = struct
  type t = { phone : string option; email : string option }
  [@@deriving show, eq]

  type error = No_contact | Invalid_email | Invalid_phone [@@deriving show]

  let parse_email email =
    let regex =
      Re.Perl.re "^[a-zA-Z0-9.$_!+-]+@[a-zA-Z0-9-]+\\.[a-z]{2,3}$" |> Re.compile
    in
    Re.execp regex email

  let make ~phone ~email =
    let ( let* ) = Result.bind in
    let* () =
      if Option.is_none phone && Option.is_none email then Error No_contact
      else Ok ()
    in
    let* () =
      match email with
      | Some email when not (parse_email email) -> Error invalid_email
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

type error = Circular_guardian [@@deriving show]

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
