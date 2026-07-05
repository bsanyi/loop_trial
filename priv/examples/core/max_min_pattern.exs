# label: Enum.max/1 or Enum.min/1
# matcher: max_min_pattern
# category: core
# order: 73

list = [5, 1, 9, 3, 8]

loop best: hd(list) do
  list = tl(list)
  if list == [], do: break(best)
  best = max(best, hd(list))
end
