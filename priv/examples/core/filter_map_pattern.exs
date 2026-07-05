# label: for ... (filter + map)
# matcher: filter_map_pattern
# category: core
# order: 8

list = [1, 2, 3, 4, 5]

loop acc: [] do
  if Enum.empty?(list), do: break(Enum.reverse(acc))
  [h | list] = list
  acc = if rem(h, 2) == 0, do: [h * 10 | acc], else: acc
end
