defmodule LoopTrial.MacroExpansion do
  @moduledoc """
  Expands Elixir macros from user-provided source code without evaluating it.
  """

  @type strategy ::
          :recursive_all
          | :loop_only
          | :loop_and_body
          | :single_pass
          | :two_passes
          | :three_passes

  @strategies %{
    "recursive_all" => :recursive_all,
    "loop_only" => :loop_only,
    "loop_and_body" => :loop_and_body,
    "single_pass" => :single_pass,
    "two_passes" => :two_passes,
    "three_passes" => :three_passes
  }
  @max_recursive_passes 24

  @expansion_env (
                   base_env = Macro.Env.prune_compile_info(__ENV__)

                   {:ok, required_env} =
                     Macro.Env.define_require(base_env, [line: 1], Loop, trace: false)

                   {:ok, imported_env} =
                     Macro.Env.define_import(
                       required_env,
                       [line: 1],
                       Loop,
                       only: [loop: 1, loop: 2],
                       trace: false
                     )

                   imported_env
                 )

  @spec expand(binary(), strategy() | binary()) :: {:ok, binary()} | {:error, binary()}
  def expand(source_code, strategy \\ :recursive_all) when is_binary(source_code) do
    with {:ok, normalized_strategy} <- normalize_strategy(strategy),
         {:ok, parsed_ast} <- parse_source(source_code),
         {:ok, expanded_ast} <- expand_ast(parsed_ast, normalized_strategy) do
      {:ok, format_code(expanded_ast)}
    end
  end

  defp normalize_strategy(strategy) when is_atom(strategy) do
    if strategy in Map.values(@strategies) do
      {:ok, strategy}
    else
      {:error, "Unknown expansion strategy: #{inspect(strategy)}"}
    end
  end

  defp normalize_strategy(strategy) when is_binary(strategy) do
    case Map.fetch(@strategies, strategy) do
      {:ok, normalized_strategy} -> {:ok, normalized_strategy}
      :error -> {:error, "Unknown expansion strategy: #{inspect(strategy)}"}
    end
  end

  defp parse_source(source_code) do
    case Code.string_to_quoted(source_code, columns: true) do
      {:ok, ast} ->
        {:ok, ast}

      {:error, {location, message, token}} when is_list(location) ->
        line = Keyword.get(location, :line, 1)
        column = Keyword.get(location, :column, 1)
        {:error, "Parse error at line #{line}, column #{column}: #{message}#{token}"}

      {:error, {line, message, token}} when is_integer(line) ->
        {:error, "Parse error at line #{line}: #{message}#{token}"}

      {:error, reason} ->
        {:error, "Parse error: #{inspect(reason)}"}
    end
  end

  defp expand_ast(ast, :single_pass), do: try_expand(fn -> {:ok, expand_by_passes(ast, 1)} end)

  defp expand_ast(ast, :two_passes), do: try_expand(fn -> {:ok, expand_by_passes(ast, 2)} end)

  defp expand_ast(ast, :three_passes), do: try_expand(fn -> {:ok, expand_by_passes(ast, 3)} end)

  defp expand_ast(ast, :recursive_all),
    do: try_expand(fn -> recursively_expand(ast, @max_recursive_passes) end)

  defp expand_ast(ast, :loop_only),
    do: try_expand(fn -> {:ok, ast |> expand_loop_macro_heads_only() |> display_ast()} end)

  defp expand_ast(ast, :loop_and_body),
    do: try_expand(fn -> {:ok, ast |> expand_loop_macros_and_body() |> display_ast()} end)

  defp try_expand(expand_fun) do
    expand_fun.()
  rescue
    error -> {:error, "Expansion error: #{Exception.message(error)}"}
  end

  defp recursively_expand(ast, 0), do: {:ok, ast}

  defp recursively_expand(ast, passes_left) do
    expanded_ast = expand_single_pass(ast)

    if expanded_ast == ast do
      {:ok, expanded_ast}
    else
      recursively_expand(expanded_ast, passes_left - 1)
    end
  end

  defp expand_once_everywhere(ast) do
    Macro.prewalk(ast, &Macro.expand_once(&1, @expansion_env))
  end

  defp expand_single_pass(ast) do
    ast
    |> expand_once_everywhere()
    |> display_ast()
  end

  defp expand_by_passes(ast, passes) when passes > 0 do
    Enum.reduce(1..passes, ast, fn _, acc_ast ->
      expand_single_pass(acc_ast)
    end)
  end

  defp expand_loop_macros_and_body(ast) do
    Macro.prewalk(ast, fn node ->
      if loop_macro_call?(node) do
        node
        |> Macro.expand_once(@expansion_env)
        |> expand_loop_body_macros()
        |> expand_once_everywhere()
      else
        node
      end
    end)
  end

  defp expand_loop_macro_heads_only(ast) do
    if loop_macro_call?(ast) do
      Macro.expand_once(ast, @expansion_env)
    else
      case ast do
        {form, meta, args} when is_list(meta) and is_list(args) ->
          {form, meta, Enum.map(args, &expand_loop_macro_heads_only/1)}

        list when is_list(list) ->
          Enum.map(list, &expand_loop_macro_heads_only/1)

        other ->
          other
      end
    end
  end

  defp expand_loop_body_macros(ast) do
    Macro.postwalk(ast, fn
      {:=, meta, [{:body, body_meta, context}, rhs]} = node ->
        case decode_embedded_ast(rhs) do
          {:ok, decoded_ast} ->
            expanded_body = expand_once_everywhere(decoded_ast)
            {:=, meta, [{:body, body_meta, context}, expanded_body]}

          :error ->
            node
        end

      node ->
        node
    end)
  end

  defp loop_macro_call?({:loop, _meta, args}) when is_list(args), do: true

  defp loop_macro_call?({{:., _meta, [{:__aliases__, _, [:Loop]}, :loop]}, _, args})
       when is_list(args),
       do: true

  defp loop_macro_call?(_), do: false

  defp format_code(ast) do
    rendered_code =
      ast
      |> display_ast()
      |> Macro.to_string()

    try do
      rendered_code
      |> Code.format_string!()
      |> IO.iodata_to_binary()
    rescue
      _ -> rendered_code
    end
  end

  defp display_ast(ast) do
    Macro.postwalk(ast, fn
      {:=, meta, [{:body, body_meta, context}, rhs]} = node ->
        case decode_embedded_ast(rhs) do
          {:ok, decoded_ast} ->
            {:=, meta, [{:body, body_meta, context}, decoded_ast]}

          :error ->
            node
        end

      node ->
        node
    end)
  end

  defp decode_embedded_ast(rhs) do
    if Macro.quoted_literal?(rhs) do
      try do
        {decoded, _binding} = Code.eval_quoted(rhs, [], __ENV__)

        if ast_shape?(decoded) do
          {:ok, decoded}
        else
          :error
        end
      rescue
        _ -> :error
      end
    else
      :error
    end
  end

  defp ast_shape?({name, _meta, args}) when is_atom(name) and is_list(args), do: true
  defp ast_shape?(_), do: false
end
