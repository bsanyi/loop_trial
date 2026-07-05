# label: Enum.zip_with/3 (adjacent pairs)
# matcher: adjacent_pairs_map_pattern
# category: more
# order: 98

list = [1, 2, 3, 4]

loop acc: [], prev: hd(list), list: tl(list) do
  if list == [], do: break(Enum.reverse(acc))
  [h | list] = list
  acc = [prev + h | acc]
  prev = h
end
