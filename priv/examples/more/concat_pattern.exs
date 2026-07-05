# label: Enum.concat/1
# matcher: concat_pattern
# category: more
# order: 9

lists = [[1, 2], [3], [], [4, 5]]

loop acc: [] do
  if lists == [], do: break(acc)
  [h | lists] = lists
  acc = acc ++ h
end
