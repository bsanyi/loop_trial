# label: Enum.all?/2 (early break)
# matcher: all_early_break_pattern
# category: more
# order: 16

list = [2, 4, 6, 8]

loop do
  if list == [], do: break(true)
  [h | list] = list
  unless rem(h, 2) == 0, do: break(false)
end
