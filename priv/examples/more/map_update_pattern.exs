# label: Map.update/4
# matcher: map_update_pattern
# category: more
# order: 89

list = [:a, :b, :a, :c, :b, :a]

loop acc: %{} do
  if list == [], do: break(acc)
  [h | list] = list
  acc = Map.update(acc, h, 10, fn existing -> existing + 5 end)
end
