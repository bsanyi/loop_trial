# label: Enum.split_while/2
# matcher: split_while_pattern
# category: more
# order: 53

list = [1, 2, 3, 6, 7]

loop left: [] do
  if list == [], do: break({Enum.reverse(left), []})
  [h | list] = list
  left = if h < 5, do: [h | left], else: break({Enum.reverse(left), [h | list]})
end
