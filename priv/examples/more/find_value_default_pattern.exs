# label: Enum.find_value/3
# matcher: find_value_default_pattern
# category: more
# order: 21

list = [1, 2, 3, 4]

loop do
  if list == [], do: break(:none)
  [h | list] = list
  score = if h > 10, do: h * 10, else: nil
  if score, do: break(score)
end
