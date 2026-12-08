defmodule ElixirTodoListWeb.TodoLiveTest do
  use ElixirTodoListWeb.ConnCase, async: false

  import Phoenix.LiveViewTest

  test "creates task persisted with Ecto and validates blank title", %{conn: conn} do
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
  end
end
