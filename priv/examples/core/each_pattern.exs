# label: Enum.each/2
# matcher: each_pattern
# category: core
# order: 38

list = ["alpha", "beta", "gamma"]

loop do
  if list == [], do: break()
  [h | list] = list
  IO.puts(h)
end
