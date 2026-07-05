# label: Enum.zip_with/2 (n-ary)
# matcher: zip_with_nary_pattern
# category: more
# order: 57

a = [1, 2, 3]
b = [10, 20, 30]
c = [100, 200, 300]

loop acc: [] do
  if a == [] or b == [] or c == [], do: break(Enum.reverse(acc))
  [x | a] = a
  [y | b] = b
  [z | c] = c
  acc = [x + y + z | acc]
end
