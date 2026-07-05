defmodule LoopTrialWeb.PageControllerTest do
  use LoopTrialWeb.ConnCase

  test "GET /", %{conn: conn} do
    conn = get(conn, ~p"/")
    assert html_response(conn, 200) =~ "Loop Macro Playground"
  end
end
