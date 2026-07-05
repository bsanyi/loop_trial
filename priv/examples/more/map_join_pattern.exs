# label: Enum.map_join/3
# matcher: map_join_pattern
# category: more
# order: 48

list = [1, 2, 3, 4]

loop acc: "", first: true do
  if list == [], do: break(acc)
  [h | list] = list
  mapped = Integer.to_string(h)
  acc = if first, do: mapped, else: acc <> "," <> mapped
  first = false
end
