# label: Enum.flat_map_reduce/3 (prepend form)
# matcher: flat_map_reduce_prepend_pattern
# category: more
# order: 14

list = [1, 2, 3]

loop mapped: [], sum: 0 do
  if list == [], do: break({Enum.concat(Enum.reverse(mapped)), sum})
  [h | list] = list
  mapped = [[h, h * 10] | mapped]
  sum = sum + h
end
