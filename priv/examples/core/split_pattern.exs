# label: Enum.split/2
# matcher: split_pattern
# category: core
# order: 55

list = [1, 2, 3, 4, 5]
n = 2

loop left: [], n: n do
  if list == [] or n == 0, do: break({Enum.reverse(left), list})
  [h | list] = list
  left = [h | left]
  n = n - 1
end
