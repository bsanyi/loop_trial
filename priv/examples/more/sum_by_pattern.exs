# label: Enum.sum_by/2
# matcher: sum_by_pattern
# category: more
# order: 32

list = [1, 2, 3, 4]

loop sum: 0 do
  if list == [], do: break(sum)
  [h | list] = list
  score = h * h
  sum = sum + score
end
