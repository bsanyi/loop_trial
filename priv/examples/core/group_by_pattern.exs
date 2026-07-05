# label: Enum.group_by/2
# matcher: group_by_pattern
# category: core
# order: 77

list = [1, 2, 3, 4, 5, 6]

loop groups: %{} do
  if list == [], do: break(groups)
  [h | list] = list
  key = rem(h, 2)
  groups = Map.update(groups, key, [h], &(&1 ++ [h]))
end
