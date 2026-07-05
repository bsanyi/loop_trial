# label: Enum.take/2
# matcher: take_pattern
# category: core
# order: 46

list = [1, 2, 3, 4, 5]
n = 3

loop acc: [], n: n do
  if list == [] or n == 0, do: break(Enum.reverse(acc))
  [h | list] = list
  acc = [h | acc]
  n = n - 1
end
