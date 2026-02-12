defmodule ToDoApiWeb.TodoController do
  use ToDoApiWeb, :controller

  alias ToDoApi.Models
  alias ToDoApi.Models.Todo

  action_fallback ToDoApiWeb.FallbackController

  def index(conn, _params) do
    todos = Models.list_todos()
    render(conn, :index, todos: todos)
  end

  def create(conn, %{"todo" => todo_params}) do
    with {:ok, %Todo{} = todo} <- Models.create_todo(todo_params) do
      conn
      |> put_status(:created)
      |> put_resp_header("location", ~p"/api/todos/#{todo}")
      |> render(:show, todo: todo)
    end
  end

  def show(conn, %{"id" => id}) do
    todo = Models.get_todo!(id)
    render(conn, :show, todo: todo)
  end

  def update(conn, %{"id" => id, "todo" => todo_params}) do
    todo = Models.get_todo!(id)

    with {:ok, %Todo{} = todo} <- Models.update_todo(todo, todo_params) do
      render(conn, :show, todo: todo)
    end
  end

  def delete(conn, %{"id" => id}) do
    todo = Models.get_todo!(id)

    with {:ok, %Todo{}} <- Models.delete_todo(todo) do
      send_resp(conn, :no_content, "")
    end
  end

  def options(conn, _params) do
    send_resp(conn, :ok, "")
  end
end
