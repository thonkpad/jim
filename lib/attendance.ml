type t =
  | Member of { subscription : Subscription.t; check_in : Ptime.t }
  | Guest of {
      customer : Customer.t;
      subscription : Subscription.t;
      check_in : Ptime.t;
    }
[@@deriving show]

let guest = function Member _ -> None | Guest { customer } -> Some customer

let subscription = function
  | Member { subscription } | Guest { subscription } -> subscription

let check_in = function Member { check_in } | Guest { check_in } -> check_in

let is_valid = function
  | Member { subscription; check_in } | Guest { subscription; check_in } ->
      Bool.not
      @@ Ptime.is_later check_in
           ~than:
             ((fun x -> Subscription.finish x |> Ptime.of_date |> Option.get)
                subscription)

let make_member ?(check_in = Ptime_clock.now ()) subscription =
  Member { subscription; check_in }

let make_guest ?(check_in = Ptime_clock.now ()) customer subscription =
  Guest { customer; subscription; check_in }
