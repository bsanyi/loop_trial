# label: Enum.zip_reduce/3 (n-ary)
# matcher: zip_reduce_nary_pattern
# category: more
# order: 58

a = [1, 2, 3]
b = [10, 20, 30]
c = [100, 200, 300]

loop total: 0 do
  if a == [] or b == [] or c == [], do: break(total)
  [x | a] = a
  [y | b] = b
  [z | c] = c
  total = total + x + y + z
end
