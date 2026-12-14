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

    if valid_isbn?(isbn) do
      isbn
      |> String.graphemes()
      |> Enum.reduce([], fn number, acc ->
        case number do
          "X" -> acc ++ [10]
          _ -> acc ++ [String.to_integer(number)]
        end
      end)
      |> apply_formula()
      |> validate_result()
    else
      false
    end
  end

  defp valid_isbn?(isbn) do
    Regex.match?(~r/^[0-9][0-9]{3}[0-9]{5}[0-9X]$/, isbn)
  end

  defp apply_formula(isbn_numbers) do
    (at(isbn_numbers, 0) * 10 + at(isbn_numbers, 1) * 9 + at(isbn_numbers, 2) * 8 +
       at(isbn_numbers, 3) * 7 + at(isbn_numbers, 4) * 6 + at(isbn_numbers, 5) * 5 +
       at(isbn_numbers, 6) * 4 + at(isbn_numbers, 7) * 3 + at(isbn_numbers, 8) * 2 +
       at(isbn_numbers, 9) * 1)
    |> rem(11)
  end

  defp validate_result(0), do: true
  defp validate_result(_), do: false

  defp at(enum, index), do: Enum.at(enum, index)
end
