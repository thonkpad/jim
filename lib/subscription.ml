let ( let* ) = Result.bind

type t = {
  customer : Customer.t;
  plan : plan;
  start : Ptime.date; [@printer Util.pp_date] [@equal Util.equal_date]
  finish : Ptime.date; [@printer Util.pp_date] [@equal Util.equal_date]
  student : bool;
  payment : payment;
}
[@@deriving show, eq]

and plan = Daily | Weekly | Monthly | TriMonthly | SixMonth | Annual
and payment = Free | Cash | Gcash

type t_error = Cant_extend_sub | Date_out_of_range

let customer t = t.customer
let plan t = t.plan
let start t = t.start
let finish t = t.finish
let student t = t.student
let payment t = t.payment
let find ts c = List.find_opt (fun x -> Customer.equal c (customer x)) ts

let make ?(start = Util.today) customer ~plan ~student ~payment =
  let add_days days =
    let start_t = Ptime.of_date start in
    match start_t with
    | None -> Error Date_out_of_range
    | Some t -> (
        match Ptime.add_span t (Ptime.Span.v (days, 0L)) with
        | Some t' -> Ok (Ptime.to_date t')
        | None -> Error Date_out_of_range)
  in
  match plan with
  | Daily -> Ok { customer; plan; start; finish = start; student; payment }
  | Weekly ->
      let* finish = add_days 7 in
      Ok { customer; plan; start; finish; student; payment }
  | Monthly ->
      let* finish = add_days 30 in
      Ok { customer; plan; start; finish; student; payment }
  | TriMonthly ->
      let* finish = add_days 90 in
      Ok { customer; plan; start; finish; student; payment }
  | SixMonth ->
      let* finish = add_days 180 in
      Ok { customer; plan; start; finish; student; payment }
  | Annual ->
      let* finish = add_days 365 in
      Ok { customer; plan; start; finish; student; payment }

let extend t days =
  let ptime_of_finish = Ptime.of_date (finish t) in
  let* new_finish =
    match
      Ptime.add_span (Option.get ptime_of_finish) (Ptime.Span.v (days, 0L))
    with
    | Some t -> Ok (Ptime.to_date t)
    | None -> Error Cant_extend_sub
  in
  Ok { t with finish = new_finish }
