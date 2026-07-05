# label: Map.merge/2
# matcher: map_merge_pattern
# category: more
# order: 90

list = [%{a: 1, b: 2}, %{c: 3}, %{a: 10}]

loop acc: %{} do
  if list == [], do: break(acc)
  [h | list] = list
  acc = Map.merge(acc, h)
end
