# label: Enum.split_while/2 (append form)
# matcher: split_while_append_pattern
# category: more
# order: 54

list = [1, 2, 3, 6, 7]

loop left: [] do
  if list == [], do: break({left, []})
  [h | list] = list
  left = if h < 5, do: left ++ [h], else: break({left, [h | list]})
end
