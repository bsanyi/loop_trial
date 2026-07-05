# label: Enum.product_by/2
# matcher: product_by_pattern
# category: more
# order: 33

list = [1, 2, 3, 4]

loop product: 1 do
  if list == [], do: break(product)
  [h | list] = list
  score = h + 1
  product = product * score
end
