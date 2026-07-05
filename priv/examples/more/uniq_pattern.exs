# label: Enum.uniq/1
# matcher: uniq_pattern
# category: more
# order: 68

list = [1, 2, 1, 3, 2, 4, 3]

loop acc: [], seen: %{} do
  if Enum.empty?(list), do: break(Enum.reverse(acc))
  [h | list] = list
  acc = if Map.has_key?(seen, h), do: acc, else: [h | acc]
  seen = Map.put(seen, h, true)
end
