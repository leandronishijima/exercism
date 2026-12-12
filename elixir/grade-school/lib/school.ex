defmodule School do
  @moduledoc """
  Simulate students in a school.

  Each student is in a grade.
  """

  @type school :: any()

  @doc """
  Create a new, empty school.
  """
  @spec new() :: school
  def new(), do: Map.new()

  @doc """
  Add a student to a particular grade in school.
  """
  @spec add(school, String.t(), integer) :: {:ok | :error, school}
  def add(school, name, grade) do
    if student_in_a_grade?(school, name) do
      {:error, school}
    else
      {:ok, Map.update(school, grade, [name], &[name | &1])}
    end
  end

  defp student_in_a_grade?(school, student_name) do
    school
    |> Map.values()
    |> Enum.any?(fn grade -> student_name in grade end)
  end

  @doc """
  Return the names of the students in a particular grade, sorted alphabetically.
  """
  @spec grade(school, integer) :: [String.t()]
  def grade(school, grade) do
    if Map.has_key?(school, grade) do
      Enum.sort(school[grade])
    else
      []
    end
  end

  @doc """
  Return the names of all the students in the school sorted by grade and name.
  """
  @spec roster(school) :: [String.t()]
  def roster(school) do
    school
    |> Enum.sort()
    |> Enum.flat_map(fn {_grade, students} ->
      Enum.sort(students)
    end)
  end
end
