type t = {
  customer : Customer.t;
  plan : plan;
  start : Ptime.date;
  finish : Ptime.date;
  payment : payment;
}

and plan = Daily | Weekly | Monthly
and payment = Free | Cash | Gcash

let customer t = t.customer
let plan t = t.plan
let start t = t.start
let finish t = t.finish
let payment t = t.payment

let expire_date t =
  let ptime_of_finish = Ptime.of_date (finish t) in
  match Ptime.add_span (Option.get ptime_of_finish) (Ptime.Span.v (1, 0L)) with
  | Some t -> Ptime.to_date t
  | None -> failwith "couldn't compute expiry date"

let make customer plan payment =
  let ( let* ) = Result.bind in
  let now = Ptime_clock.now () in
  let start = Ptime.to_date now in
  let add_days days =
    match Ptime.add_span now (Ptime.Span.v (days, 0L)) with
    | Some t -> Ok (Ptime.to_date t)
    | None -> Error "date out of range"
  in
  match plan with
  | Daily -> Ok { customer; plan; start; finish = start; payment }
  | Weekly ->
      let* finish = add_days 7 in
      Ok { customer; plan; start; finish; payment }
  | Monthly ->
      let* finish = add_days 30 in
      Ok { customer; plan; start; finish; payment }

let extend t days =
  let ptime_of_finish = Ptime.of_date (finish t) in
  let new_finish =
    match
      Ptime.add_span (Option.get ptime_of_finish) (Ptime.Span.v (days, 0L))
    with
    | Some t -> Ptime.to_date t
    | None -> failwith "failed to extend subscription"
  in
  { t with finish = new_finish }
