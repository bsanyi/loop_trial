# label: MapSet.new/1 or /2
# matcher: into_mapset_pattern
# category: more
# order: 81

list = ["a", "b", "a", "c"]

loop set: MapSet.new() do
  if list == [], do: break(set)
  [h | list] = list
  set = MapSet.put(set, String.upcase(h))
end
