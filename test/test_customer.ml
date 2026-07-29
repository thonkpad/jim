open Jim.Customer

module John = struct
  let name = "John Doe"
  let phone = Some "67"
  let sex = Male
  let guardian = None
  let register_date = (2026, 7, 21)

  let t =
    match make ~register_date name phone ~sex ~guardian with
    | Ok t -> t
    | Error _ -> Alcotest.fail "John fixture should construct successfully"
end

module Jane = struct
  let name = "Jane Doe"
  let phone = Some "69"
  let sex = Female
  let guardian = Some John.t
  let register_date = (2026, 7, 24)

  let t =
    match make ~register_date name phone ~sex ~guardian with
    | Ok t -> t
    | Error _ -> Alcotest.fail "Jane fixture should construct successfully"
end

let test_name () = Alcotest.(check string) "same name" John.name (name John.t)

let test_phone () =
  Alcotest.(check (option string)) "same phone" John.phone (phone John.t)

let test_sex () = Alcotest.(check bool) "same sex" true (sex John.t = Male)

let test_guardian_none () =
  Alcotest.(check bool) "same no guardian" true (guardian John.t = None)

let test_guardian_some () =
  Alcotest.(check bool)
    "john guardian of jane" true
    (guardian Jane.t = Some John.t)

let test_register_date () =
  Alcotest.(check (triple int int int))
    "same register_date" (2026, 7, 21) (register_date John.t)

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
