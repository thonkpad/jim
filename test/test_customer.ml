open Jim.Customer

module To_test = struct
  let name = "John Doe"
  let phone = Some "67"
  let sex = Male
  let guardian = None
  let register_date = (2026, 7, 21)
  let john = make ~register_date name phone ~sex ~guardian
end

let test_name () =
  Alcotest.(check string) "same name" To_test.name (name To_test.john)

let test_phone () =
  Alcotest.(check (option string))
    "same phone" To_test.phone (phone To_test.john)

let test_sex () = Alcotest.(check bool) "same sex" true (sex To_test.john = Male)

let test_guardian () =
  Alcotest.(check bool) "same no guardian" true (guardian To_test.john = None)

let test_register_date () =
  Alcotest.(check (triple int int int))
    "same register_date" (2026, 7, 21)
    (register_date To_test.john)

let () =
  let open Alcotest in
  run "Customer"
    [
      ( "equality",
        [
          test_case "name" `Quick test_name;
          test_case "phone" `Quick test_phone;
          test_case "sex" `Quick test_sex;
          test_case "guardian" `Quick test_guardian;
          test_case "register_date" `Quick test_register_date;
        ] );
    ]
