defmodule MyMenuWeb.PageController do
  use MyMenuWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
