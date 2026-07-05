# label: Group-by (Map.get + Map.put)
# matcher: group_by_get_put_pattern
# category: more
# order: 78

list = [1, 2, 3, 4, 5, 6]

loop acc: %{} do
  if list == [], do: break(acc)
  [h | list] = list
  key = rem(h, 2)
  bucket = Map.get(acc, key, [])
  acc = Map.put(acc, key, bucket ++ [h])
end
