# label: Enum.with_index |> Enum.filter
# matcher: index_aware_filter_pattern
# category: more
# order: 86

list = [10, 20, 30, 40, 50]

loop acc: [], i: 0 do
  if list == [], do: break(Enum.reverse(acc))
  [h | list] = list
  acc = if h > 15 and i > 0, do: [h | acc], else: acc
  i = i + 1
end
