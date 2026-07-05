# label: Enum.drop/2
# matcher: drop_pattern
# category: core
# order: 52

list = [1, 2, 3, 4, 5]
n = 2

loop n: n do
  if list == [] or n == 0, do: break(list)
  [_ | list] = list
  n = n - 1
end
