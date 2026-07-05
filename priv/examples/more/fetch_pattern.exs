# label: Enum.fetch/2
# matcher: fetch_pattern
# category: more
# order: 30

list = [10, 20, 30, 40, 50]
wanted = 2

loop index: 0 do
  if list == [], do: break(:error)
  [h | list] = list
  if index == wanted, do: break({:ok, h})
  index = index + 1
end
