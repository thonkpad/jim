open Jim.Customer
open Test_common

let test_name () = Alcotest.(check string) "same name" "John Doe" (name john)

let test_phone () =
  Alcotest.(check (option string)) "same phone" (Some "67") (phone john)

let test_sex () = Alcotest.(check bool) "same sex" true (sex john = Male)

let test_guardian_none () =
  Alcotest.(check bool) "same no guardian" true (guardian john = None)

let test_guardian_some () =
  Alcotest.(check customer_testable)
    "john guardian of jane" john
    (guardian jane |> Option.get)

let test_register_date () =
  Alcotest.(check (triple int int int))
    "same register_date" (2026, 7, 21) (register_date john)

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
