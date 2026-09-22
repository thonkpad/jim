open Jim.Customer
open Test_common

let test_name () =
  Alcotest.(check string)
    "same name" "John Doe"
    (john |> Result.get_ok |> personal |> Personal.name)

let test_phone () =
  Alcotest.(check (option string))
    "same phone" (Some "09171234567")
    (john |> Result.get_ok |> contact |> Contact.phone)

let test_sex () =
  Alcotest.(check bool)
    "same sex" true
    (john |> Result.get_ok |> personal |> Personal.sex = Personal.Male)

let test_guardian_none () =
  Alcotest.(check bool)
    "same no guardian" true
    (john |> Result.get_ok |> guardian = None)

let test_guardian_some () =
  Alcotest.(check customer_testable)
    "john guardian of jane" (john |> Result.get_ok)
    (jane |> Result.get_ok |> guardian |> Option.get)

let test_register_date () =
  Alcotest.(check (triple int int int))
    "same register_date" (2026, 7, 21)
    (john |> Result.get_ok |> register_date)

let () =
  let open Alcotest in
  run "Customer"
    [
      ( "equality",
        [
          test_case "name" `Quick test_name;
          test_case "phone" `Quick test_phone;
          test_case "sex" `Quick test_sex;
          test_case "no guardian" `Quick test_guardian_none;
          test_case "some guardian" `Quick test_guardian_some;
          test_case "register_date" `Quick test_register_date;
        ] );
    ]
