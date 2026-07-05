# label: Enum.split_with/2
# matcher: partition_pattern
# category: core
# order: 43

list = [1, 2, 3, 4, 5, 6]

loop left: [], right: [] do
  if Enum.empty?(list), do: break({Enum.reverse(left), Enum.reverse(right)})
  [h | list] = list
  {left, right} = if rem(h, 2) == 0, do: {[h | left], right}, else: {left, [h | right]}
end
