# label: Enum.zip/2
# matcher: zip_pattern
# category: core
# order: 62

a = [1, 2, 3, 4]
b = [10, 20, 30, 40]

loop acc: [] do
  if a == [] or b == [], do: break(Enum.reverse(acc))
  [x | a] = a
  [y | b] = b
  acc = [{x, y} | acc]
end
