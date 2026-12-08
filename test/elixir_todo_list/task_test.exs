defmodule ElixirTodoList.TaskTest do
  use ElixirTodoList.DataCase, async: true

  alias ElixirTodoList.Task

  test "inserts valid task and rejects blank title" do
    assert {:ok, task} =
             %Task{}
             |> Task.changeset(%{title: "Testar o Repo"})
             |> Repo.insert()

    assert task.title == "Testar o Repo"
    assert task.completed == false

    assert {:error, changeset} =
             %Task{}
             |> Task.changeset(%{})
             |> Repo.insert()

    assert %{title: ["can't be blank"]} =
             Ecto.Changeset.traverse_errors(changeset, fn {msg, _opts} -> msg end)
  end
end
