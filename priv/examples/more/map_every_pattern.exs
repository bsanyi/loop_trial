# label: Enum.map_every/3
# matcher: map_every_pattern
# category: more
# order: 49

list = [1, 2, 3, 4, 5, 6, 7]
n = 3

loop acc: [], i: 0 do
  if list == [], do: break(Enum.reverse(acc))
  [h | list] = list
  acc = if rem(i, n) == 0, do: [h * 10 | acc], else: [h | acc]
  i = i + 1
end
