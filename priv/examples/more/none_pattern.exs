# label: none? (not Enum.any?)
# matcher: none_pattern
# category: more
# order: 17

list = [1, 3, 5, 7]

loop do
  if list == [], do: break(true)
  [h | list] = list
  if rem(h, 2) == 0, do: break(false)
end
