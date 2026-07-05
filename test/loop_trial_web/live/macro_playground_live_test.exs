defmodule LoopTrialWeb.MacroPlaygroundLiveTest do
  use LoopTrialWeb.ConnCase, async: true

  import Phoenix.LiveViewTest
  alias LoopTrial.MacroExpansion

  @loop_source """
  list = [1, 2, 3, 4]

  loop acc: [] do
    if Enum.empty?(list), do: break(Enum.reverse(acc))
    [head | list] = list
    acc = [head * 2 | acc]
  end
  """

  test "renders the playground layout", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/")

    assert has_element?(view, "#macro-playground")
    assert has_element?(view, "#source-panel")
    assert has_element?(view, "#expanded-panel")
    assert has_element?(view, "#expansion-strategy")
    assert has_element?(view, "#expansion-strategy option[value='loop_and_body']")
    assert has_element?(view, "#expansion-strategy option[value='two_passes']")
    assert has_element?(view, "#expansion-strategy option[value='three_passes']")
    assert has_element?(view, "#vim-mode-toggle")
    assert has_element?(view, "#example-core-list")
    assert has_element?(view, "#example-more-panel")
    assert has_element?(view, "#example-btn-core__map_pattern")
  end

  test "loads example source when a demo button is clicked", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/")

    view
    |> element("#example-btn-core__map_pattern")
    |> render_click()

    assert_push_event(view, "source_code_updated", %{source_code: source_code})
    assert source_code =~ "loop acc: [] do"
    assert source_code =~ "acc = [h * 2 | acc]"

    assert_push_event(view, "expanded_code_updated", %{expanded_code: expanded_code})
    assert expanded_code =~ "Enum.map"
  end

  test "updates expanded code when source changes", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/")

    render_hook(view, "source_changed", %{
      "source_code" => @loop_source,
      "strategy" => "recursive_all"
    })

    assert_push_event(view, "expanded_code_updated", %{expanded_code: expanded_code})
    assert expanded_code =~ "Enum.map"
  end

  test "returns readable parse errors", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/")

    render_hook(view, "source_changed", %{
      "source_code" => "loop do\n  value =\nend",
      "strategy" => "recursive_all"
    })

    assert_push_event(view, "expanded_code_updated", %{expanded_code: expanded_code})
    assert expanded_code =~ "# Expansion error"
    assert expanded_code =~ "Parse error"
  end

  test "strategy selection changes expansion behavior", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/")

    source_code = "unless true, do: :ok"

    render_hook(view, "source_changed", %{
      "source_code" => source_code,
      "strategy" => "recursive_all"
    })

    assert_push_event(view, "expanded_code_updated", %{expanded_code: recursive_output})
    refute recursive_output =~ "unless"
    assert recursive_output =~ "case true do"

    render_hook(view, "source_changed", %{
      "source_code" => source_code,
      "strategy" => "loop_only"
    })

    assert_push_event(view, "expanded_code_updated", %{expanded_code: loop_only_output})
    assert loop_only_output =~ "unless"
  end

  test "loop and body strategy expands macros inside loop body" do
    source_code = """
    loop do
      if list == [], do: break(nil)
      [h | list] = list
      score = if rem(h, 2) == 0, do: h * 10, else: nil
      if score, do: break(score)
    end
    """

    assert {:ok, loop_only_output} = MacroExpansion.expand(source_code, "loop_only")
    assert {:ok, loop_and_body_output} = MacroExpansion.expand(source_code, "loop_and_body")

    assert loop_only_output =~ "if rem(h, 2) == 0 do"
    assert loop_and_body_output =~ "case rem(h, 2) == 0 do"
  end

  test "two and three pass strategies repeat single pass expansion", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/")

    render_hook(view, "source_changed", %{
      "source_code" => @loop_source,
      "strategy" => "single_pass"
    })

    assert_push_event(view, "expanded_code_updated", %{expanded_code: single_pass_output})

    render_hook(view, "source_changed", %{
      "source_code" => @loop_source,
      "strategy" => "two_passes"
    })

    assert_push_event(view, "expanded_code_updated", %{expanded_code: two_passes_output})

    render_hook(view, "source_changed", %{
      "source_code" => @loop_source,
      "strategy" => "three_passes"
    })

    assert_push_event(view, "expanded_code_updated", %{expanded_code: three_passes_output})

    assert {:ok, expected_two_passes_output} =
             MacroExpansion.expand(single_pass_output, "single_pass")

    assert two_passes_output == expected_two_passes_output

    assert {:ok, expected_three_passes_output} =
             MacroExpansion.expand(expected_two_passes_output, "single_pass")

    assert three_passes_output == expected_three_passes_output
  end
end
