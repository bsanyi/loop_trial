# label: List.delete_at + tail append
# matcher: list_delete_at_tail_pattern
# category: more
# order: 91

list = [1, 2, 3]
other_list = [10, 11]
target = 0

loop acc: [], i: 0 do
  if list == [], do: break(Enum.reverse(acc) ++ other_list)
  [h | list] = list
  acc = if i != target, do: [h | acc], else: acc
  i = i + 1
end
