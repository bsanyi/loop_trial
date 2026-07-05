# label: Enum.dedup_by/2
# matcher: dedup_by_pattern
# category: more
# order: 66

list = [1, 3, 5, 2, 4, 7, 9, 10]

loop acc: [], prev_key: nil do
  if Enum.empty?(list), do: break(Enum.reverse(acc))
  [h | list] = list
  key = rem(h, 2)
  acc = if key == prev_key, do: acc, else: [h | acc]
  prev_key = key
end
