type t = { subscription : Subscription.t; check_in : Ptime.t }

let subscription t = t.subscription
let check_in t = t.check_in

let is_valid t =
  let finish =
    subscription t |> Subscription.finish |> Ptime.of_date |> Option.get
  in
  check_in t |> Ptime.is_later ~than:finish |> Bool.not

let make subscription =
  let check_in = Ptime_clock.now () in
  { subscription; check_in }
