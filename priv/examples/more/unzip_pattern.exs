# label: Enum.unzip/1
# matcher: unzip_pattern
# category: more
# order: 63

pairs = [{1, :a}, {2, :b}, {3, :c}]

loop left: [], right: [] do
  if pairs == [], do: break({Enum.reverse(left), Enum.reverse(right)})
  [pair | pairs] = pairs
  left = [elem(pair, 0) | left]
  right = [elem(pair, 1) | right]
end
