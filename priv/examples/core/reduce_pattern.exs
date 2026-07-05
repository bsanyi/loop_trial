# label: Enum.reduce/3 (or sum/product)
# matcher: reduce_pattern
# category: core
# order: 84

list = [1, 2, 3, 4]

loop acc: 100 do
  if list == [], do: break(acc)
  [h | list] = list
  acc = acc + h
end
