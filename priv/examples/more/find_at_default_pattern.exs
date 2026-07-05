# label: Enum.at/3
# matcher: find_at_default_pattern
# category: more
# order: 26

list = [10, 20, 30, 40, 50]
wanted = 3

loop index: 0 do
  if list == [], do: break(:missing)
  [h | list] = list
  if index == wanted, do: break(h)
  index = index + 1
end
