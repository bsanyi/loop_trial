# label: Enum.drop_while/2
# matcher: drop_while_pattern
# category: core
# order: 42

list = [1, 2, 3, 6, 7]

loop do
  if list == [], do: break([])
  [h | list] = list
  unless h < 5, do: break([h | list])
end
