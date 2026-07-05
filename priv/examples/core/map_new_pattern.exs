# label: Map.new/2
# matcher: map_new_pattern
# category: core
# order: 79

list = [1, 2, 3, 4]

loop acc: %{} do
  if list == [], do: break(acc)
  [h | list] = list
  acc = Map.put(acc, Integer.to_string(h), h * h)
end
