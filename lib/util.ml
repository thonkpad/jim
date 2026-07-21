module Date = struct
  type t = Ptime.date

  let pp fmt (y, m, d) = Format.fprintf fmt "%04d-%02d-%02d" y m d
end
