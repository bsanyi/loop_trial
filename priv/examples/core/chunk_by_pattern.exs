# label: Enum.chunk_by/2
# matcher: chunk_by_pattern
# category: core
# order: 45

list = [1, 3, 5, 2, 4, 7]

loop chunks: [], chunk: [], key: nil, started: false do
  if list == [], do: break(Enum.reverse(if chunk == [], do: chunks, else: [Enum.reverse(chunk) | chunks]))
  [h | list] = list
  current_key = rem(h, 2)

  {chunks, chunk, key, started} =
    if started and current_key != key do
      {[Enum.reverse(chunk) | chunks], [h], current_key, true}
    else
      {chunks, [h | chunk], current_key, true}
    end
end
