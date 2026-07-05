# label: Enum.max_by/2 or Enum.min_by/2
# matcher: max_by_min_by_pattern
# category: more
# order: 71

list = [-5, 1, -9, 3, 8]

loop best: hd(list), best_key: abs(hd(list)) do
  list = tl(list)
  if list == [], do: break(best)
  candidate = hd(list)
  candidate_key = abs(candidate)

  {best, best_key} =
    if candidate_key > best_key do
      {candidate, candidate_key}
    else
      {best, best_key}
    end
end
