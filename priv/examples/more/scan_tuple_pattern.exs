# label: Enum.scan/3 (tuple update form)
# matcher: scan_tuple_pattern
# category: more
# order: 82

list = [1, 2, 3, 4]

loop acc: [], running: 0 do
  if Enum.empty?(list), do: break(Enum.reverse(acc))
  [h | list] = list
  {running, acc} = {running + h, [running + h | acc]}
end
