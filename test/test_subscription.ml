open Jim.Subscription
open Test_common

let test_customer () =
  let open Jim.Customer in
  Alcotest.(check customer_testable)
    "its john" (john |> Result.get_ok) (customer monthly_sub)

let test_plan () =
  Alcotest.(check string)
    "monthly plan" "Subscription.Monthly"
    (plan monthly_sub |> show_plan)

let test_start () =
  Alcotest.(check (triple int int int))
    "July 29 2026" (2026, 7, 29) (start monthly_sub)

let test_finish () =
  Alcotest.(check (triple int int int))
    "August 28 2026" (2026, 8, 28) (finish monthly_sub)

let test_payment () =
  Alcotest.(check string)
    "cash payment" "Subscription.Cash"
    (payment monthly_sub |> show_payment)

let () =
  let open Alcotest in
  run "Subscription"
    [
      ( "equality",
        [
          test_case "customer" `Quick test_customer;
          test_case "plan" `Quick test_plan;
          test_case "start" `Quick test_start;
          test_case "payment" `Quick test_payment;
        ] );
      ( "invariant",
        [ test_case "correct finish date computed" `Quick test_finish ] );
    ]
