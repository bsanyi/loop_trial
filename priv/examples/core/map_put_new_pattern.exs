# label: Map.put_new/3 via reduce
# matcher: map_put_new_pattern
# category: core
# order: 80

list = [1, 2, 3, 4, 5, 6]

loop acc: %{} do
  if list == [], do: break(acc)
  [h | list] = list
  key = rem(h, 3)
  acc = Map.put_new(acc, key, h)
end
