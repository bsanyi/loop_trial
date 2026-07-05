# label: Range down (n..1)
# matcher: range_down_pattern
# category: more
# order: 102

n = 5

loop i: n, acc: 0 do
  if i == 0, do: break(acc)
  acc = acc + i
  i = i - 1
end
