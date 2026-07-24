type t = { products : Product.t list; order_time : Ptime.t; satisfied : bool }
[@@deriving show]

let products t = t.products
let order_time t = t.order_time
let satisfied t = t.satisfied

let total_cost t =
  List.fold_left (fun acc p -> acc + Product.price p) 0 (products t)

let change t n = total_cost t - n

let make ?(order_time = Ptime_clock.now ()) products satisfied =
  { products; order_time; satisfied }
