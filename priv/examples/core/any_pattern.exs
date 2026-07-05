# label: Enum.any?/2
# matcher: any_pattern
# category: core
# order: 36

list = [1, 3, 5, 8]

loop result: false do
  if list == [], do: break(result)
  [h | list] = list
  result = result or rem(h, 2) == 0
end
