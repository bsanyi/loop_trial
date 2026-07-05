# label: Enum.take_while/2 (append form)
# matcher: take_while_append_pattern
# category: more
# order: 40

list = [1, 2, 3, 6, 7]

loop acc: [] do
  if list == [], do: break(acc)
  [h | list] = list
  acc = if h < 5, do: acc ++ [h], else: break(acc)
end
