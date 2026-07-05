# label: Enum.reduce_while/3
# matcher: reduce_while_pattern
# category: core
# order: 64

list = [2, 4, 6, 8, 10]
limit = 12

loop acc: 0 do
  if list == [], do: break(acc)
  [h | list] = list
  if acc + h > limit, do: break(acc)
  acc = acc + h
end
