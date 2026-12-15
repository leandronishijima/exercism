defmodule MatchingBrackets do
  @doc """
  Checks that all the brackets and braces in the string are matched correctly, and nested correctly
  """

  @opposite_map %{
    ")" => "(",
    "]" => "[",
    "}" => "{"
  }

  @spec check_brackets(String.t()) :: boolean
  def check_brackets(str) do
    str
    |> String.graphemes()
    |> Enum.reduce_while([], fn
      char, acc when char in ["(", "[", "{"] ->
        {:cont, [char | acc]}

      char, [head | tail]
      when is_map_key(@opposite_map, char) and :erlang.map_get(char, @opposite_map) == head ->
        {:cont, tail}

      char, _ when is_map_key(@opposite_map, char) ->
        {:halt, false}

      _, acc ->
        {:cont, acc}
    end)
    |> brackets_validated?()
  end

  defp brackets_validated?([]), do: true
  defp brackets_validated?(_), do: false
end
