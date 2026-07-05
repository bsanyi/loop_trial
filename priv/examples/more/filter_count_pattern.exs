# label: Filter + count
# matcher: filter_count_pattern
# category: more
# order: 100

list = [1, 2, 3, 4, 5]

loop acc: [], count: 0 do
  if list == [], do: break({Enum.reverse(acc), count})
  [h | list] = list

  if h > 2 do
    acc = [h | acc]
    count = count + 1
  end
end
