defmodule Tournament do
  @doc """
  Given `input` lines representing two teams and whether the first of them won,
  lost, or reached a draw, separated by semicolons, calculate the statistics
  for each team's number of games played, won, drawn, lost, and total points
  for the season, and return a nicely-formatted string table.

  A win earns a team 3 points, a draw earns 1 point, and a loss earns nothing.

  Order the outcome by most total points for the season, and settle ties by
  listing the teams in alphabetical order.
  """
  @header "Team                           | MP |  W |  D |  L |  P"

  @spec tally(input :: list(String.t())) :: String.t()
  def tally(input) do
    input
    |> parse_input()
    |> Enum.reduce(%{}, fn [team_1, team_2, result], acc ->
      process_result(acc, team_1, team_2, result)
    end)
    |> print_results()
    |> Enum.join("\n")
  end

  defp parse_input(input) do
    input
    |> Enum.reduce([], fn line, acc ->
      case String.split(line, ";") do
        [team_1, team_2, result] when result in ["win", "loss", "draw"] ->
          acc ++ [[team_1, team_2, result]]

        _ ->
          acc
      end
    end)
  end

  defp print_results(teams_map) do
    teams_map
    |> Enum.map(fn {key, value} -> {key, value} end)
    |> Enum.sort_by(fn {team, %{p: points}} ->
      {-points, team}
    end)
    |> Enum.map(fn {team, stats} -> print_team(team, stats) end)
    |> List.insert_at(0, @header)
  end

  defp print_team(team, team_results) do
    %{mp: matches, w: wins, d: draws, l: loses, p: points} = team_results

    [
      String.pad_trailing(team, 30),
      format_number(matches),
      format_number(wins),
      format_number(draws),
      format_number(loses),
      format_number(points)
    ]
    |> Enum.join(" | ")
  end

  defp format_number(number), do: String.pad_leading("#{number}", 2)

  defp process_result(map, team_1, team_2, "win") do
    map
    |> Map.update(team_1, %{mp: 1, w: 1, d: 0, l: 0, p: 3}, fn team_1_results ->
      team_1_results
      |> Map.update!(:mp, &(&1 + 1))
      |> Map.update!(:w, &(&1 + 1))
      |> Map.update!(:p, &(&1 + 3))
    end)
    |> Map.update(team_2, %{mp: 1, w: 0, d: 0, l: 1, p: 0}, fn team_2_results ->
      team_2_results
      |> Map.update!(:mp, &(&1 + 1))
      |> Map.update!(:l, &(&1 + 1))
    end)
  end

  defp process_result(map, team_1, team_2, "loss") do
    map
    |> Map.update(team_1, %{mp: 1, w: 0, d: 0, l: 1, p: 0}, fn team_1_results ->
      team_1_results
      |> Map.update!(:mp, &(&1 + 1))
      |> Map.update!(:l, &(&1 + 1))
    end)
    |> Map.update(team_2, %{mp: 1, w: 1, d: 0, l: 0, p: 3}, fn team_2_results ->
      team_2_results
      |> Map.update!(:mp, &(&1 + 1))
      |> Map.update!(:w, &(&1 + 1))
      |> Map.update!(:p, &(&1 + 3))
    end)
  end

  defp process_result(map, team_1, team_2, "draw") do
    map
    |> Map.update(team_1, %{mp: 1, w: 0, d: 1, l: 0, p: 1}, fn team_1_results ->
      team_1_results
      |> Map.update!(:mp, &(&1 + 1))
      |> Map.update!(:d, &(&1 + 1))
      |> Map.update!(:p, &(&1 + 1))
    end)
    |> Map.update(team_2, %{mp: 1, w: 0, d: 1, l: 0, p: 1}, fn team_2_results ->
      team_2_results
      |> Map.update!(:mp, &(&1 + 1))
      |> Map.update!(:d, &(&1 + 1))
      |> Map.update!(:p, &(&1 + 1))
    end)
  end
end
