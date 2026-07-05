# label: Enum.filter/2
# matcher: filter_pattern
# category: core
# order: 3

list = [1, 2, 3, 4, 5, 6]

loop acc: [] do
  if Enum.empty?(list), do: break(Enum.reverse(acc))
  [h | list] = list
  acc = if rem(h, 2) == 0, do: [h | acc], else: acc
end
