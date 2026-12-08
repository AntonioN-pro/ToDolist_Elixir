defmodule ElixirTodoListWeb.TodoLiveTest do
  use ElixirTodoListWeb.ConnCase, async: false

  import Phoenix.LiveViewTest

  alias ElixirTodoList.Repo
  alias ElixirTodoList.Task

  test "full CRUD: create, validate, toggle complete and delete persisted tasks", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/")

    assert has_element?(view, "#task-form")
    assert has_element?(view, "#task-list")

    view
    |> form("#task-form", task: %{title: ""})
    |> render_submit()

    assert render(view) =~ "can&#39;t be blank"

    view
    |> form("#task-form", task: %{title: "Estudar LiveView com Ecto"})
    |> render_submit()

    assert render(view) =~ "Estudar LiveView com Ecto"
    assert render(view) =~ "Tarefa salva com sucesso!"

    task = Repo.get_by!(Task, title: "Estudar LiveView com Ecto")
    refute task.completed
    assert has_element?(view, "#task-#{task.id}")

    view
    |> form("#task-form-#{task.id}", task: %{completed: "true"})
    |> render_change()

    assert Repo.get!(Task, task.id).completed
    assert has_element?(view, "#task-#{task.id} label.line-through")

    view
    |> form("#task-form-#{task.id}", task: %{completed: "false"})
    |> render_change()

    refute Repo.get!(Task, task.id).completed
    refute has_element?(view, "#task-#{task.id} label.line-through")

    view
    |> element("#delete-task-#{task.id}")
    |> render_click()

    refute has_element?(view, "#task-#{task.id}")
    assert is_nil(Repo.get(Task, task.id))
    assert render(view) =~ "Tarefa removida com sucesso!"
  end
end
