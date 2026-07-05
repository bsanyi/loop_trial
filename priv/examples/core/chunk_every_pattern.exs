# label: Enum.chunk_every/2..4
# matcher: chunk_every_pattern
# category: core
# order: 44

list = [1, 2, 3, 4, 5, 6, 7]
size = 3

loop acc: [] do
  if list == [], do: break(Enum.reverse(acc))
  chunk = Enum.take(list, size)
  list = Enum.drop(list, size)
  acc = [chunk | acc]
end
