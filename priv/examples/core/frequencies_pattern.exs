# label: Enum.frequencies/1
# matcher: frequencies_pattern
# category: core
# order: 74

list = [:a, :b, :a, :c, :a, :b]

loop freq: %{} do
  if list == [], do: break(freq)
  [h | list] = list
  freq = Map.update(freq, h, 1, &(&1 + 1))
end
