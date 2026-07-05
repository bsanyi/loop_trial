# label: Enum.at/2 (offset form)
# matcher: find_at_offset_pattern
# category: more
# order: 25

list = [10, 20, 30, 40, 50]
wanted = 7

loop index: 5 do
  if list == [], do: break(nil)
  [h | list] = list
  if index == wanted, do: break(h)
  index = index + 1
end
