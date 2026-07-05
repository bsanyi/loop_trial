defmodule LoopTrial.Examples do
  @moduledoc """
  Loads loop macro example snippets from `priv/examples/**/*.exs`.
  """

  @default_order 1000

  @type example :: %{
          id: binary(),
          label: binary(),
          matcher: binary(),
          category: binary(),
          order: non_neg_integer(),
          source_code: binary(),
          path: binary()
        }

  @spec list_examples() :: [example()]
  def list_examples do
    examples_dir()
    |> Path.join("**/*.exs")
    |> Path.wildcard()
    |> Enum.map(&build_example/1)
    |> Enum.sort_by(&example_sort_key/1)
  end

  defp examples_dir do
    :loop_trial
    |> :code.priv_dir()
    |> to_string()
    |> Path.join("examples")
  end

  defp build_example(path) do
    content = File.read!(path)
    lines = String.split(content, "\n", trim: false)
    {metadata, header_line_count} = parse_header(lines)

    source_code =
      lines |> Enum.drop(header_line_count) |> Enum.join("\n") |> String.trim_leading()

    relative_path = Path.relative_to(path, examples_dir())
    matcher = Map.get(metadata, :matcher, Path.basename(path, ".exs"))

    %{
      id: id_from_relative_path(relative_path),
      label: Map.get(metadata, :label, default_label(matcher)),
      matcher: matcher,
      category: normalize_category(Map.get(metadata, :category)),
      order: parse_order(Map.get(metadata, :order)),
      source_code: source_code,
      path: relative_path
    }
  end

  defp parse_header(lines) do
    lines
    |> Enum.with_index()
    |> Enum.reduce_while({%{}, 0}, fn {line, _idx}, {metadata, consumed_lines} ->
      trimmed = String.trim(line)

      cond do
        trimmed == "" ->
          {:cont, {metadata, consumed_lines + 1}}

        String.starts_with?(trimmed, "#") ->
          parsed_metadata = parse_metadata_line(trimmed)

          {:cont, {Map.merge(metadata, parsed_metadata), consumed_lines + 1}}

        true ->
          {:halt, {metadata, consumed_lines}}
      end
    end)
  end

  defp parse_metadata_line("#" <> line) do
    case String.split(line, ":", parts: 2) do
      [raw_key, raw_value] ->
        key = raw_key |> String.trim() |> String.downcase()
        value = String.trim(raw_value)

        case key do
          "label" -> %{label: value}
          "matcher" -> %{matcher: value}
          "category" -> %{category: value}
          "order" -> %{order: value}
          _ -> %{}
        end

      _ ->
        %{}
    end
  end

  defp parse_order(nil), do: @default_order

  defp parse_order(value) when is_binary(value) do
    case Integer.parse(value) do
      {parsed, _rest} when parsed >= 0 -> parsed
      _ -> @default_order
    end
  end

  defp parse_order(_), do: @default_order

  defp normalize_category(nil), do: "more"

  defp normalize_category(value) when is_binary(value) do
    normalized = String.downcase(String.trim(value))

    if normalized in ["core", "more"], do: normalized, else: "more"
  end

  defp normalize_category(_), do: "more"

  defp example_sort_key(example) do
    category_rank =
      case example.category do
        "core" -> 0
        _ -> 1
      end

    {category_rank, example.order, String.downcase(example.label), example.id}
  end

  defp id_from_relative_path(relative_path) do
    relative_path
    |> Path.rootname()
    |> String.replace("/", "__")
    |> String.replace(~r/[^a-zA-Z0-9_-]/, "-")
  end

  defp default_label(matcher) do
    matcher
    |> String.replace_suffix("_pattern", "")
    |> String.replace("_", " ")
    |> String.trim()
  end
end
