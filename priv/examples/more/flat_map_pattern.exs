# label: Enum.flat_map/2
# matcher: flat_map_pattern
# category: more
# order: 11

list = [1, 2, 3]

loop acc: [] do
  if list == [], do: break(acc)
  [h | list] = list
  acc = acc ++ [h, h * 10]
end
