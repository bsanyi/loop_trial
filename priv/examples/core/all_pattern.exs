# label: Enum.all?/2
# matcher: all_pattern
# category: core
# order: 37

list = [2, 4, 6, 8]

loop result: true do
  if list == [], do: break(result)
  [h | list] = list
  result = result and rem(h, 2) == 0
end
