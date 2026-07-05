# label: List.insert_at/3
# matcher: list_insert_at_pattern
# category: more
# order: 93

list = [1, 2, 3]
target = 1
value = 99

loop acc: [], i: 0 do
  if list == [], do: break(Enum.reverse(acc))
  [h | list] = list
  acc = if i == target, do: [h, value | acc], else: [h | acc]
  i = i + 1
end
