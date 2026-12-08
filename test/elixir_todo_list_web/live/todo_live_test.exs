defmodule ElixirTodoListWeb.TodoLiveTest do
  use ElixirTodoListWeb.ConnCase, async: true

  import Phoenix.LiveViewTest

  test "renders initial in-memory tasks and adds a new task", %{conn: conn} do
    {:ok, view, _html} = live(conn, ~p"/")

    assert has_element?(view, "#task-list")
    assert render(view) =~ "Comprar leite"

    view
    |> element("form")
    |> render_submit(%{title: "Estudar Elixir"})

    assert render(view) =~ "Estudar Elixir"
  end
end
