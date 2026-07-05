# label: Enum.scan/3
# matcher: scan_pattern
# category: core
# order: 83

list = [1, 2, 3, 4]

loop acc: [], running: 0 do
  if Enum.empty?(list), do: break(Enum.reverse(acc))
  [h | list] = list
  running = running + h
  acc = [running | acc]
end
