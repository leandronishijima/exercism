defmodule StateOfTicTacToe do
  @doc """
  Determine the state a game of tic-tac-toe where X starts.
  """
  @spec game_state(board :: String.t()) :: {:ok, :win | :ongoing | :draw} | {:error, String.t()}
  def game_state(board) do
    rows = parse_board(board)
    %{x: count_x, o: count_o} = count_moves(rows)
    difference = count_x - count_o

    lines = lines(rows)
    x_won? = winner?(lines, "X")
    o_won? = winner?(lines, "O")

    cond do
      difference < 0 ->
        {:error, "Wrong turn order: O started"}

      difference > 1 ->
        {:error, "Wrong turn order: X went twice"}

      (x_won? and difference == 0) or (o_won? and difference == 1) ->
        {:error, "Impossible board: game should have ended after the game was won"}

      x_won? or o_won? ->
        {:ok, :win}

      count_x + count_o == 9 ->
        {:ok, :draw}

      true ->
        {:ok, :ongoing}
    end
  end

  defp parse_board(board) do
    board
    |> String.split()
    |> Enum.map(&String.graphemes/1)
  end

  defp count_moves(rows) do
    cells = List.flatten(rows)

    %{
      x: Enum.count(cells, &(&1 == "X")),
      o: Enum.count(cells, &(&1 == "O"))
    }
  end

  defp lines(rows), do: rows ++ columns(rows) ++ diagonals(rows)

  defp columns(rows), do: Enum.zip_with(rows, & &1)

  defp diagonals([[a, _, b], [_, c, _], [d, _, e]]), do: [[a, c, e], [b, c, d]]

  defp winner?(lines, player), do: [player, player, player] in lines
end
