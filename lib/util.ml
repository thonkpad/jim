let pp_date fmt (y, m, d) = Format.fprintf fmt "%04d-%02d-%02d" y m d
let today = Ptime.to_date (Ptime_clock.now ())
