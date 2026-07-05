# label: Enum.at/3 (offset form)
# matcher: find_at_default_offset_pattern
# category: more
# order: 24

list = [10, 20, 30, 40, 50]
wanted = 7

loop index: 5 do
  if list == [], do: break(:missing)
  [h | list] = list
  if index == wanted, do: break(h)
  index = index + 1
end
