# label: Enum.map_intersperse/3
# matcher: map_intersperse_pattern
# category: more
# order: 47

list = [1, 2, 3, 4]

loop acc: [], first: true do
  if list == [], do: break(Enum.reverse(acc))
  [h | list] = list
  mapped = Integer.to_string(h)
  acc = if first, do: [mapped | acc], else: [mapped, ", " | acc]
  first = false
end
