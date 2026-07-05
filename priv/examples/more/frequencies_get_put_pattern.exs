# label: Frequencies (Map.get + Map.put)
# matcher: frequencies_get_put_pattern
# category: more
# order: 76

list = [1, 2, 3, 4, 5, 6]

loop freq: %{} do
  if list == [], do: break(freq)
  [h | list] = list
  key = rem(h, 2)
  count = Map.get(freq, key, 0)
  freq = Map.put(freq, key, count + 1)
end
