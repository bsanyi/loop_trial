# label: Enum.find/3
# matcher: find_default_pattern
# category: more
# order: 19

list = [1, 2, 3, 4, 5]

loop do
  if list == [], do: break(:not_found)
  [h | list] = list
  if h > 10, do: break(h)
end
