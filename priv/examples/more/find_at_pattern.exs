# label: Enum.at/2
# matcher: find_at_pattern
# category: more
# order: 27

list = [10, 20, 30, 40, 50]
wanted = 2

loop index: 0 do
  if list == [], do: break(nil)
  [h | list] = list
  if index == wanted, do: break(h)
  index = index + 1
end
