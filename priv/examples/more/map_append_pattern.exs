# label: Enum.map/2 (append form)
# matcher: map_append_pattern
# category: more
# order: 2

list = [1, 2, 3, 4]

loop acc: [] do
  if list == [], do: break(acc)
  [h | list] = list
  acc = acc ++ [h * 2]
end
