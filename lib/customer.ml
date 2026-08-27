(* TODO: Refactor [Customer.t] into a composite record type. *)
type t = {
  name : string;
  phone : string option;
  email : string option;
  sex : sex;
  guardian : t option;
  birthdate : Ptime.date; [@printer Util.pp_date] [@equal Util.equal_date]
  register_date : Ptime.date; [@printer Util.pp_date] [@equal Util.equal_date]
}
[@@deriving show, eq]

and sex = Male | Female

type t_error = Empty_name | Circular_guardian | No_contact | Invalid_email
[@@deriving show]

let name t = t.name
let phone t = t.phone
let email t = t.email
let sex t = t.sex
let guardian t = t.guardian
let birthdate t = t.birthdate
let register_date t = t.register_date

let age ?(today = Util.today) t =
  let by, bm, bd = birthdate t in
  let ty, tm, td = today in
  let age = ty - by in
  if (tm, td) < (bm, bd) then age - 1 else age

let parse_email email =
  let regex =
    Re.Perl.re "^[a-zA-Z0-9.$_!+-]+@[a-zA-Z0-9-]+\\.[a-z]{2,3}$" |> Re.compile
  in
  Re.execp regex email

let is_circular t = match guardian t with Some t' -> t = t' | None -> false

let make ?(register_date = Util.today) name phone email ~sex ~guardian birthdate
    =
  let ( let* ) = Result.bind in
  let* () = if String.is_empty name then Error Empty_name else Ok () in
  let* () =
    if Option.is_none phone && Option.is_none email then Error No_contact
    else Ok ()
  in
  let* () =
    match email with
    | Some email when not (parse_email email) -> Error Invalid_email
    | _ -> Ok ()
  in
  let t = { name; phone; email; sex; guardian; register_date; birthdate } in
  if is_circular t then Error Circular_guardian else Ok t
