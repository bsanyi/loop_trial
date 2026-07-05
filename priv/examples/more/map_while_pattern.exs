# label: Map-while (reduce_while form)
# matcher: map_while_pattern
# category: more
# order: 41

list = [1, 2, 3, 6, 7]

loop acc: [] do
  if Enum.empty?(list), do: break(Enum.reverse(acc))
  [h | list] = list
  if h > 4, do: break(Enum.reverse(acc))
  acc = [h * 10 | acc]
end
