# label: Enum.with_index |> Enum.map
# matcher: index_aware_map_pattern
# category: more
# order: 85

list = [10, 20, 30]

loop acc: [], i: 0 do
  if list == [], do: break(Enum.reverse(acc))
  [h | list] = list
  acc = [h + i | acc]
  i = i + 1
end
