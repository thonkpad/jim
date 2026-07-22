let pp_date fmt (y, m, d) = Format.fprintf fmt "%04d-%02d-%02d" y m d
let eq_date (y, m, d) (y', m', d') = y = y' && m = m' && d = d'
let today = Ptime.to_date (Ptime_clock.now ())
