defmodule LoopTrial.ExamplesTest do
  use ExUnit.Case, async: true

  alias LoopTrial.Examples

  test "loads examples from priv/examples with parsed metadata" do
    examples = Examples.list_examples()

    assert length(examples) >= 80

    map_example = Enum.find(examples, &(&1.matcher == "map_pattern"))

    assert map_example.label == "Enum.map/2"
    assert map_example.category == "core"
    assert map_example.path == "core/map_pattern.exs"
    assert map_example.source_code =~ "loop acc: [] do"
    refute String.starts_with?(map_example.source_code, "# label:")
  end

  test "sorts core examples before more examples" do
    examples = Examples.list_examples()

    first_more_index = Enum.find_index(examples, &(&1.category == "more"))

    last_core_index =
      examples
      |> Enum.with_index()
      |> Enum.filter(fn {example, _index} -> example.category == "core" end)
      |> List.last()
      |> elem(1)

    assert last_core_index < first_more_index
  end
end
