# label: Enum.member?/2
# matcher: member_pattern
# category: core
# order: 22

list = [1, 2, 3, 4]
target = 3

loop do
  if list == [], do: break(false)
  [h | list] = list
  if h == target, do: break(true)
end
