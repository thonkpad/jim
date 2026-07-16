type t = { subscription : Subscription.t; check_in : Ptime.t }

let subscription t = t.subscription
let check_in t = t.check_in

let is_valid t =
  let expire_date =
    subscription t |> Subscription.expire_date |> Ptime.of_date |> Option.get
  in
  Ptime.is_earlier (check_in t) ~than:expire_date

let make subscription =
  let check_in = Ptime_clock.now () in
  { subscription; check_in }
