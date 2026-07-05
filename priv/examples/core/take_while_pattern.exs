# label: Enum.take_while/2
# matcher: take_while_pattern
# category: core
# order: 39

list = [1, 2, 3, 6, 7]

loop acc: [] do
  if Enum.empty?(list), do: break(Enum.reverse(acc))
  [h | list] = list
  acc = if h < 5, do: [h | acc], else: break(Enum.reverse(acc))
end
