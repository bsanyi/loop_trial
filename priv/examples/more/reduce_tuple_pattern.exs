# label: Reduce tuple accumulators
# matcher: reduce_tuple_pattern
# category: more
# order: 103

list = [1, 2, 3, 4]

loop sum: 0, count: 0 do
  if list == [], do: break({sum, count})
  [h | list] = list
  sum = sum + h
  count = count + 1
end
