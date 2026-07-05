# label: Enum.reject/2
# matcher: reject_pattern
# category: core
# order: 5

list = [1, 2, 3, 4, 5, 6]

loop acc: [] do
  if Enum.empty?(list), do: break(Enum.reverse(acc))
  [h | list] = list
  acc = if rem(h, 2) == 0, do: acc, else: [h | acc]
end
