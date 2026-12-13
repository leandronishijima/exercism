defmodule Frequency do
  @doc """
  Count letter frequency in parallel.

  Returns a map of characters to frequencies.

  The number of worker processes to use can be set with 'workers'.
  """
  @spec frequency([String.t()], pos_integer) :: map
  def frequency(texts, workers) do
    texts
    |> Task.async_stream(&count_letter_frequencies/1, max_concurrency: workers)
    |> Enum.reduce(%{}, fn {:ok, map}, acc ->
      Map.merge(acc, map, fn _k, v1, v2 ->
        v1 + v2
      end)
    end)
  end

  defp count_letter_frequencies(text) do
    text
    |> String.downcase()
    |> String.graphemes()
    |> Enum.filter(&String.match?(&1, ~r(\p{L})u))
    |> Enum.frequencies()
  end
end
