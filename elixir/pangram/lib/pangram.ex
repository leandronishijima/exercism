defmodule Pangram do
  @doc """
  Determines if a word or sentence is a pangram.
  A pangram is a sentence using every letter of the alphabet at least once.

  Returns a boolean.

    ## Examples

      iex> Pangram.pangram?("the quick brown fox jumps over the lazy dog")
      true

  """

  @alphabet_size 26
  @regex_non_alphabet_chars ~r/[^a-z]+/

  @spec pangram?(String.t()) :: boolean
  def pangram?(sentence) do
    sentence
    |> String.downcase()
    |> String.replace(@regex_non_alphabet_chars, "")
    |> String.graphemes()
    |> MapSet.new()
    |> MapSet.size()
    |> alphabet_size?()
  end

  defp alphabet_size?(@alphabet_size), do: true
  defp alphabet_size?(_), do: false
end
