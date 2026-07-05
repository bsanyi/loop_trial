# label: Enum.frequencies_by/2
# matcher: frequencies_by_pattern
# category: more
# order: 75

list = [1, 2, 3, 4, 5, 6]

loop freq: %{} do
  if list == [], do: break(freq)
  [h | list] = list
  key = rem(h, 2)
  freq = Map.update(freq, key, 1, &(&1 + 1))
end
