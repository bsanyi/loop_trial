# label: Enum.min_max_by/2
# matcher: min_max_by_pattern
# category: more
# order: 70

list = [5, 1, 9, 3, 8]

loop min_val: hd(list), min_key: abs(hd(list)), max_val: hd(list), max_key: abs(hd(list)) do
  list = tl(list)
  if list == [], do: break({min_val, max_val})
  candidate = hd(list)
  candidate_key = abs(candidate)

  {min_val, min_key} =
    if candidate_key < min_key do
      {candidate, candidate_key}
    else
      {min_val, min_key}
    end

  {max_val, max_key} =
    if candidate_key > max_key do
      {candidate, candidate_key}
    else
      {max_val, max_key}
    end
end
