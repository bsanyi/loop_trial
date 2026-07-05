# label: Sliding window reduce
# matcher: sliding_window_reduce_pattern
# category: more
# order: 96

list = [1, 4, 2, 8, 5]

loop acc: 0, prev: hd(list), list: tl(list) do
  if list == [], do: break(acc)
  [h | list] = list
  acc = acc + abs(h - prev)
  prev = h
end
