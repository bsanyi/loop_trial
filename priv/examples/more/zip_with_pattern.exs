# label: Enum.zip_with/3
# matcher: zip_with_pattern
# category: more
# order: 60

a = [1, 2, 3, 4]
b = [10, 20, 30, 40]

loop acc: [] do
  if a == [] or b == [], do: break(Enum.reverse(acc))
  [x | a] = a
  [y | b] = b
  acc = [x * y | acc]
end
