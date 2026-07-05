defmodule LoopTrialWeb.MacroPlaygroundLive do
  use LoopTrialWeb, :live_view

  alias LoopTrial.Examples
  alias LoopTrial.MacroExpansion

  @default_source_code """
  list = [1, 2, 3, 4]

  loop acc: [] do
    if Enum.empty?(list), do: break(Enum.reverse(acc))
    [head | list] = list
    acc = [head * 2 | acc]
  end
  """

  @default_strategy "recursive_all"
  @strategies [
    {"Recursive all macros", "recursive_all"},
    {"Loop macros only", "loop_only"},
    {"Loop macro and body", "loop_and_body"},
    {"Single pass", "single_pass"},
    {"Two passes", "two_passes"},
    {"Three passes", "three_passes"}
  ]

  @impl true
  def mount(_params, _session, socket) do
    examples = Examples.list_examples()
    {core_examples, more_examples} = Enum.split_with(examples, &(&1.category == "core"))
    default_example = List.first(core_examples) || List.first(examples)

    source_code =
      if is_nil(default_example), do: @default_source_code, else: default_example.source_code

    expanded_code = expand_code(source_code, @default_strategy)

    {:ok,
     socket
     |> assign(:page_title, "Loop Macro Playground")
     |> assign(:current_scope, nil)
     |> assign(:source_code, source_code)
     |> assign(:expanded_code, expanded_code)
     |> assign(:selected_strategy, @default_strategy)
     |> assign(:strategies, @strategies)
     |> assign(:vim_enabled, true)
     |> assign(:core_examples, core_examples)
     |> assign(:more_examples, more_examples)
     |> assign(:examples_by_id, Map.new(examples, &{&1.id, &1}))}
  end

  @impl true
  def handle_event("source_changed", params, socket) do
    source_code = Map.get(params, "source_code", "")
    selected_strategy = normalize_strategy(Map.get(params, "strategy", @default_strategy))
    expanded_code = expand_code(source_code, selected_strategy)

    socket =
      socket
      |> assign(:source_code, source_code)
      |> assign(:selected_strategy, selected_strategy)
      |> assign(:expanded_code, expanded_code)
      |> push_event("expanded_code_updated", %{expanded_code: expanded_code})

    {:noreply, socket}
  end

  @impl true
  def handle_event("load_example", %{"id" => example_id}, socket) do
    case Map.fetch(socket.assigns.examples_by_id, example_id) do
      {:ok, example} ->
        expanded_code = expand_code(example.source_code, socket.assigns.selected_strategy)

        socket =
          socket
          |> assign(:source_code, example.source_code)
          |> assign(:expanded_code, expanded_code)
          |> push_event("source_code_updated", %{
            source_code: example.source_code,
            example_id: example.id
          })
          |> push_event("expanded_code_updated", %{expanded_code: expanded_code})

        {:noreply, socket}

      :error ->
        {:noreply, socket}
    end
  end

  defp normalize_strategy(strategy)
       when strategy in [
              "recursive_all",
              "loop_only",
              "loop_and_body",
              "single_pass",
              "two_passes",
              "three_passes"
            ],
       do: strategy

  defp normalize_strategy(_), do: @default_strategy

  defp expand_code(source_code, strategy) do
    case MacroExpansion.expand(source_code, strategy) do
      {:ok, expanded_code} ->
        expanded_code

      {:error, message} ->
        """
        # Expansion error
        #{message}
        """
    end
  end
end
