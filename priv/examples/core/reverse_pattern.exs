# label: Enum.reverse/1
# matcher: reverse_pattern
# category: core
# order: 7

list = [1, 2, 3, 4]

loop acc: [] do
  if list == [], do: break(acc)
  [h | list] = list
  acc = [h | acc]
end
