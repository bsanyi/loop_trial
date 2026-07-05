# label: While multi-state
# matcher: while_multi_pattern
# category: more
# order: 105

a = 1
b = 2
c = 3

loop a: a, b: b, c: c do
  if a > 10, do: break({a, b, c})
  a = a + 1
  b = b + 2
  c = c + 3
end
