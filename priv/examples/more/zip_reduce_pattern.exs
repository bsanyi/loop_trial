# label: Enum.zip_reduce/4
# matcher: zip_reduce_pattern
# category: more
# order: 61

a = [1, 2, 3, 4]
b = [10, 20, 30, 40]

loop total: 0 do
  if a == [] or b == [], do: break(total)
  [x | a] = a
  [y | b] = b
  total = total + x * y
end
