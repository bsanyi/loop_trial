# label: Enum.map/2
# matcher: map_pattern
# category: core
# order: 1

list = [1, 2, 3, 4]

loop acc: [] do
  if Enum.empty?(list), do: break(Enum.reverse(acc))
  [h | list] = list
  acc = [h * 2 | acc]
end
