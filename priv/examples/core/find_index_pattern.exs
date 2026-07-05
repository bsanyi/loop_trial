# label: Enum.find_index/2
# matcher: find_index_pattern
# category: core
# order: 28

list = [10, 20, 30, 40, 50]

loop index: 0 do
  if list == [], do: break(nil)
  [h | list] = list
  if h > 35, do: break(index)
  index = index + 1
end
