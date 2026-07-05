# label: List.update_at/3
# matcher: list_update_at_pattern
# category: more
# order: 92

list = [1, 2, 3]
target = 1

loop acc: [], i: 0 do
  if list == [], do: break(Enum.reverse(acc))
  [h | list] = list
  acc = if i == target, do: [h * 10 | acc], else: [h | acc]
  i = i + 1
end
