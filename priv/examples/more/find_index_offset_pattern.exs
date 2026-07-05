# label: Enum.find_index/2 (offset form)
# matcher: find_index_offset_pattern
# category: more
# order: 29

list = [10, 20, 30, 40, 50]

loop index: 3 do
  if list == [], do: break(nil)
  [h | list] = list
  if h > 35, do: break(index)
  index = index + 1
end
