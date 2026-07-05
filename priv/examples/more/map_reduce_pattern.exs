# label: Enum.map_reduce/3
# matcher: map_reduce_pattern
# category: more
# order: 13

list = [1, 2, 3, 4]

loop mapped: [], sum: 0 do
  if list == [], do: break({Enum.reverse(mapped), sum})
  [h | list] = list
  mapped = [h * 2 | mapped]
  sum = sum + h
end
