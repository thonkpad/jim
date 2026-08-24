open Jim

let ptime_testable = Alcotest.testable Ptime.pp Ptime.equal
let customer_testable = Jim.Customer.(Alcotest.testable pp equal)
let subscription_testable = Jim.Subscription.(Alcotest.testable pp equal)
let attendance_testable = Jim.Attendance.(Alcotest.testable pp equal)

let john =
  let name = "John Doe" in
  let phone = Some "67" in
  let email = Some "johndoe@prageru.edu" in
  let sex = Customer.Male in
  let guardian = None in
  let register_date = (2026, 7, 21) in
  let birthdate = (2001, 11, 23) in
  let t =
    match
      Customer.make ~register_date name phone email ~sex ~guardian birthdate
    with
    | Ok t -> t
    | Error _ -> Alcotest.fail "John fixture should construct successfully"
  in
  t

let jane =
  let name = "Jane Doe" in
  let phone = Some "69" in
  let email = None in
  let sex = Customer.Female in
  let guardian = Some john in
  let register_date = (2026, 7, 24) in
  let birthdate = (1998, 1, 3) in
  let t =
    match
      Customer.make ~register_date name phone email ~sex ~guardian birthdate
    with
    | Ok t -> t
    | Error _ -> Alcotest.fail "Jane fixture should construct successfully"
  in
  t

let monthly_sub =
  let customer = john in
  let plan = Subscription.Monthly in
  let start = (2026, 7, 29) in
  let payment = Subscription.Cash in
  let t =
    match Subscription.make ~start customer ~plan ~payment with
    | Ok t -> t
    | Error _ -> Alcotest.fail "monthly_sub should construct successfully"
  in
  t

let attendance_john_member =
  let subscription = monthly_sub in
  let check_in =
    match Ptime.of_date_time ((2026, 7, 30), ((16, 50, 0), 0)) with
    | Some t -> t
    | None -> Alcotest.fail "bad Ptime.t instance"
  in
  Attendance.make_member ~check_in subscription

let attendance_john_member_invalid =
  let subscription = monthly_sub in
  let check_in =
    match Ptime.of_date_time ((2026, 9, 11), ((16, 50, 0), 0)) with
    | Some t -> t
    | None -> Alcotest.fail "bad Ptime.t instance"
  in
  Attendance.make_member ~check_in subscription

let attendance_jane_guest =
  let customer = jane in
  let subscription = monthly_sub in
  let check_in =
    match Ptime.of_date_time ((2026, 7, 30), ((16, 50, 0), 0)) with
    | Some t -> t
    | None -> Alcotest.fail "bad Ptime.t instance"
  in
  Attendance.make_guest ~check_in customer subscription

let attendance_jane_guest_invalid =
  let customer = jane in
  let subscription = monthly_sub in
  let check_in =
    match Ptime.of_date_time ((2026, 9, 11), ((16, 50, 0), 0)) with
    | Some t -> t
    | None -> Alcotest.fail "bad Ptime.t instance"
  in
  Attendance.make_guest ~check_in customer subscription
