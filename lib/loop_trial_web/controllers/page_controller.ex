defmodule LoopTrialWeb.PageController do
  use LoopTrialWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
