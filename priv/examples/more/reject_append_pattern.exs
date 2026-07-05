# label: Enum.reject/2 (append form)
# matcher: reject_append_pattern
# category: more
# order: 6

list = [1, 2, 3, 4, 5, 6]

loop acc: [] do
  if list == [], do: break(acc)
  [h | list] = list
  acc = if rem(h, 2) == 0, do: acc, else: acc ++ [h]
end
