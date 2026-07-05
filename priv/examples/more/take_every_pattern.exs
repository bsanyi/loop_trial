# label: Enum.take_every/2
# matcher: take_every_pattern
# category: more
# order: 50

list = [1, 2, 3, 4, 5, 6, 7]
n = 2

loop acc: [], i: 0 do
  if list == [], do: break(Enum.reverse(acc))
  [h | list] = list
  acc = if rem(i, n) == 0, do: [h | acc], else: acc
  i = i + 1
end
