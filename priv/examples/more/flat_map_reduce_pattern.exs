# label: Enum.flat_map_reduce/3
# matcher: flat_map_reduce_pattern
# category: more
# order: 15

list = [1, 2, 3]

loop mapped: [], sum: 0 do
  if list == [], do: break({mapped, sum})
  [h | list] = list
  mapped = mapped ++ [h, h * 10]
  sum = sum + h
end
