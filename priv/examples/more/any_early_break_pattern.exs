# label: Enum.any?/2 (early break)
# matcher: any_early_break_pattern
# category: more
# order: 23

list = [1, 3, 5, 8]

loop do
  if list == [], do: break(false)
  [h | list] = list
  if rem(h, 2) == 0, do: break(true)
end
