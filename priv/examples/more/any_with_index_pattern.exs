# label: Any with index
# matcher: any_with_index_pattern
# category: more
# order: 101

list = [1, 2, 3, 4, 5]

loop i: 0 do
  if list == [], do: break({false, nil})
  [h | list] = list
  if h > 3, do: break({true, i})
  i = i + 1
end
