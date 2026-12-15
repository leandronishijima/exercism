defmodule IsbnVerifier do
  @doc """
    Checks if a string is a valid ISBN-10 identifier

    ## Examples

      iex> IsbnVerifier.isbn?("3-598-21507-X")
      true

      iex> IsbnVerifier.isbn?("3-598-2K507-0")
      false

  """
  @spec isbn?(String.t()) :: boolean
  def isbn?(isbn) do
    isbn = String.replace(isbn, "-", "")

    valid_isbn?(isbn) && valid_checksum?(isbn)
  end

  defp valid_checksum?(isbn) do
    isbn
    |> String.graphemes()
    |> Enum.map(&to_digit/1)
    |> weighted_sum()
    |> divisible_by_11()
  end

  defp to_digit("X"), do: 10
  defp to_digit(number), do: String.to_integer(number)

  defp valid_isbn?(isbn),
    do: Regex.match?(~r/^[0-9]{9}[0-9X]\z/, isbn)

  defp weighted_sum(isbn_numbers) do
    isbn_numbers
    |> Enum.zip(10..1//-1)
    |> Enum.sum_by(fn {isbn_number, n} ->
      isbn_number * n
    end)
  end

  defp divisible_by_11(result), do: rem(result, 11) == 0
end
