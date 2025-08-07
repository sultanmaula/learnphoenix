defmodule LearnphoenixWeb.PageController do
  use LearnphoenixWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
