# label: Enum.min_max/1
# matcher: min_max_pattern
# category: more
# order: 72

list = [5, 1, 9, 3, 8]

loop min_val: hd(list), max_val: hd(list) do
  list = tl(list)
  if list == [], do: break({min_val, max_val})
  min_val = min(min_val, hd(list))
  max_val = max(max_val, hd(list))
end
