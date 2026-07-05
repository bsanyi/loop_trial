# label: Enum.find_value/2
# matcher: find_value_pattern
# category: more
# order: 20

list = [1, 2, 3, 4]

loop do
  if list == [], do: break(nil)
  [h | list] = list
  score = if rem(h, 2) == 0, do: h * 10, else: nil
  if score, do: break(score)
end
