# label: Split count-up
# matcher: split_count_up_pattern
# category: more
# order: 95

list = [1, 2, 3, 4, 5]
n = 3

loop prefix: [], suffix: list, count: 0 do
  if count >= n, do: break({Enum.reverse(prefix), suffix})
  [h | suffix] = suffix
  prefix = [h | prefix]
  count = count + 1
end
