# label: Enum.slice/2
# matcher: slice_pattern
# category: more
# order: 94

list = [1, 2, 3, 4, 5, 6, 7, 8]
start = 2
stop = 5

loop acc: [], i: 0 do
  if list == [] or i >= stop, do: break(Enum.reverse(acc))
  [h | list] = list
  acc = if i >= start, do: [h | acc], else: acc
  i = i + 1
end
