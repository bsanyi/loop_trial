# label: Enum.uniq_by/2
# matcher: uniq_by_pattern
# category: more
# order: 69

list = [1, 2, 3, 4, 5, 6, 7]

loop acc: [], seen: %{} do
  if Enum.empty?(list), do: break(Enum.reverse(acc))
  [h | list] = list
  key = rem(h, 3)
  acc = if Map.has_key?(seen, key), do: acc, else: [h | acc]
  seen = Map.put(seen, key, true)
end
