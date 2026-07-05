# label: Enum.count_until/2
# matcher: count_until_pattern
# category: more
# order: 83

list = [1, 2, 3, 4, 5, 6, 7]
limit = 3

loop count: 0 do
  if list == [], do: break(count)
  [_h | list] = list
  count = count + 1
  if count >= limit, do: break(count)
end
