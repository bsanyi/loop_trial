# label: Enum.find/2
# matcher: find_pattern
# category: core
# order: 18

list = [1, 2, 3, 4, 5]

loop do
  if list == [], do: break(nil)
  [h | list] = list
  if h > 3, do: break(h)
end
