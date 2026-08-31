open Jim.Attendance
open Test_common

let test_member_subscription () =
  let open Jim.Subscription in
  Alcotest.(check subscription_testable)
    "its monthly" monthly_sub
    (attendance_john_member |> Result.get_ok |> subscription)

let test_member_check_in () =
  let expected =
    match Ptime.of_date_time ((2026, 7, 30), ((16, 50, 0), 0)) with
    | Some t -> t
    | None -> Alcotest.fail "invalid expected date_time"
  in
  Alcotest.(check ptime_testable)
    "member check_in matches" expected
    (attendance_john_member |> Result.get_ok |> check_in)

let test_member_invalid () =
  Alcotest.(check string)
    "should be invalid member" "Attendance.Invalid_check_in"
    (attendance_john_member_invalid |> Result.get_error |> show_t_error)

let test_guest_customer () =
  Alcotest.(check customer_testable)
    "its jane" (jane |> Result.get_ok)
    (attendance_jane_guest |> Result.get_ok |> guest |> Option.get)

let test_guest_subscription () =
  Alcotest.(check subscription_testable)
    "its john's monthly sub" monthly_sub
    (attendance_jane_guest |> Result.get_ok |> subscription)

let test_guest_check_in () =
  let expected =
    match Ptime.of_date_time ((2026, 7, 30), ((16, 50, 0), 0)) with
    | Some t -> t
    | None -> Alcotest.fail "invalid expected date_time"
  in
  Alcotest.(check ptime_testable)
    "guest check_in matches" expected
    (attendance_jane_guest |> Result.get_ok |> check_in)

let test_guest_invalid () =
  Alcotest.(check string)
    "should be invalid guest" "Attendance.Invalid_check_in"
    (attendance_jane_guest_invalid |> Result.get_error |> show_t_error)

let () =
  let open Alcotest in
  run "Attendance"
    [
      ( "equality",
        [
          test_case "member subscription" `Quick test_member_subscription;
          test_case "member check_in" `Quick test_member_check_in;
          test_case "guest customer" `Quick test_guest_customer;
          test_case "guest subscription" `Quick test_guest_subscription;
          test_case "guest check_in" `Quick test_guest_check_in;
        ] );
      ( "error assertion",
        [
          test_case "member invalid check_in" `Quick test_member_invalid;
          test_case "guest invalid check_in" `Quick test_guest_invalid;
        ] );
    ]
