# label: Reduce to constant
# matcher: reduce_constant_pattern
# category: more
# order: 104

list = [1, 2, 3]

loop do
  if list == [], do: break(%{sum: 6, count: 3})
  [_h | list] = list
end
