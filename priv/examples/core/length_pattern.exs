# label: length/1
# matcher: length_pattern
# category: core
# order: 35

list = [:a, :b, :c, :d]

loop count: 0 do
  if list == [], do: break(count)
  [_ | list] = list
  count = count + 1
end
