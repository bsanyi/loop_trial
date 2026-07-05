# label: Enum.concat/2
# matcher: concat_two_pattern
# category: more
# order: 10

list1 = [1, 2, 3]
list2 = [:a, :b]

loop acc: [] do
  if list1 == [], do: break(acc ++ list2)
  [h | list1] = list1
  acc = acc ++ [h]
end
