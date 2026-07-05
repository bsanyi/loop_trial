# label: Enum.with_index |> Enum.each
# matcher: index_aware_each_pattern
# category: more
# order: 87

list = [:a, :b, :c]

loop i: 0 do
  if list == [], do: break(:ok)
  [h | list] = list
  _ = {i, h}
  i = i + 1
end
