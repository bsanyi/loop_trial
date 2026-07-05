# label: Enum.drop_every/2
# matcher: drop_every_pattern
# category: more
# order: 51

list = [1, 2, 3, 4, 5, 6, 7]
n = 2

loop acc: [], i: 0 do
  if list == [], do: break(Enum.reverse(acc))
  [h | list] = list
  acc = if rem(i, n) == 0, do: acc, else: [h | acc]
  i = i + 1
end
