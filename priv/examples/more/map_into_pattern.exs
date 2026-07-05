# label: Enum.into/2 (Map)
# matcher: map_into_pattern
# category: more
# order: 88

list = [1, 2, 3]

loop acc: %{} do
  if list == [], do: break(acc)
  [h | list] = list
  acc = Map.put(acc, h, h * 2)
end
