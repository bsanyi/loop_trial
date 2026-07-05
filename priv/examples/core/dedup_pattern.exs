# label: Enum.dedup/1
# matcher: dedup_pattern
# category: core
# order: 65

list = [1, 1, 2, 2, 2, 3, 3, 4]

loop acc: [], prev: nil do
  if Enum.empty?(list), do: break(Enum.reverse(acc))
  [h | list] = list
  acc = if h == prev, do: acc, else: [h | acc]
  prev = h
end
