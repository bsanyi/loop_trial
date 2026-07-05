# label: Enum.with_index/2
# matcher: with_index_pattern
# category: core
# order: 56

list = [:a, :b, :c]

loop acc: [], i: 10 do
  if Enum.empty?(list), do: break(Enum.reverse(acc))
  [h | list] = list
  acc = [{h, i} | acc]
  i = i + 1
end
