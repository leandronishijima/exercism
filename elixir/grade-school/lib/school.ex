defmodule School do
  @moduledoc """
  Simulate students in a school.

  Each student is in a grade.
  """

  @type school :: %{optional(integer) => [String.t()]}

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
    |> Enum.any?(fn grade_students -> student_name in grade_students end)
  end

  @doc """
  Return the names of the students in a particular grade, sorted alphabetically.
  """
  @spec grade(school, integer) :: [String.t()]
  def grade(school, grade) do
    school
    |> Map.get(grade, [])
    |> Enum.sort()
  end

  @doc """
  Return the names of all the students in the school sorted by grade and name.
  """
  @spec roster(school) :: [String.t()]
  def roster(school) do
    school
    |> Map.keys()
    |> Enum.sort()
    |> Enum.flat_map(&grade(school, &1))
  end
end
