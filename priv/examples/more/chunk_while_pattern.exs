# label: Enum.chunk_while/4
# matcher: chunk_while_pattern
# category: more
# order: 99

list = [1, 2, -1, 3, 4, -2, 5]

loop chunks: [], chunk: [] do
  if list == [], do: break(Enum.reverse([Enum.reverse(chunk) | chunks]))
  [h | list] = list

  if h >= 0 do
    chunk = [h | chunk]
  else
    chunks = [Enum.reverse(chunk) | chunks]
    chunk = [h]
  end
end
