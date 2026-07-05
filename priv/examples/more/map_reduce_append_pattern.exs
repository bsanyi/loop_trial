# label: Enum.map_reduce/3 (append form)
# matcher: map_reduce_append_pattern
# category: more
# order: 12

list = [1, 2, 3, 4]

loop mapped: [], sum: 0 do
  if list == [], do: break({mapped, sum})
  [h | list] = list
  mapped = mapped ++ [h * 2]
  sum = sum + h
end
