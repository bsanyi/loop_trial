# label: List.delete_at/2
# matcher: delete_at_pattern
# category: more
# order: 34

list = [10, 20, 30, 40, 50]
target = 2

loop acc: [], i: 0 do
  if list == [], do: break(Enum.reverse(acc))
  [h | list] = list
  acc = if i == target, do: acc, else: [h | acc]
  i = i + 1
end
