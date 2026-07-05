# label: Enum.count/2
# matcher: count_pattern
# category: core
# order: 31

list = [1, 2, 3, 4, 5, 6]

loop count: 0 do
  if list == [], do: break(count)
  [h | list] = list
  count = if rem(h, 2) == 0, do: count + 1, else: count
end
