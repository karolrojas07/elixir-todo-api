defmodule ToDoApiWeb.PageController do
  use ToDoApiWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
