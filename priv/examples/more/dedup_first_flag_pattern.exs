# label: Enum.dedup/1 (first flag form)
# matcher: dedup_first_flag_pattern
# category: more
# order: 67

list = [1, 1, 2, 2, 2, 3, 3, 4]

loop acc: [], prev: nil, started: false do
  if Enum.empty?(list), do: break(Enum.reverse(acc))
  [h | list] = list
  acc = if started and h == prev, do: acc, else: [h | acc]
  prev = h
  started = true
end
