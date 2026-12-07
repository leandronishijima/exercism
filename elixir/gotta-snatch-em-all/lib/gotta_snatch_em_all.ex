defmodule GottaSnatchEmAll do
  @type card :: String.t()
  @type collection :: MapSet.t(card())

  @spec new_collection(card()) :: collection()
  def new_collection(card) do
    MapSet.new([card])
  end

  @spec add_card(card(), collection()) :: {boolean(), collection()}
  def add_card(card, collection),
    do: {MapSet.member?(collection, card), MapSet.put(collection, card)}

  @spec trade_card(card(), card(), collection()) :: {boolean(), collection()}
  def trade_card(your_card, their_card, collection) do
    has_your_card =
      not MapSet.member?(collection, their_card) && MapSet.member?(collection, your_card)

    {has_your_card,
     collection
     |> MapSet.delete(your_card)
     |> MapSet.put(their_card)}
  end

  @spec remove_duplicates([card()]) :: [card()]
  def remove_duplicates(cards) do
    cards
    |> MapSet.new()
    |> MapSet.to_list()
    |> Enum.sort()
  end

  @spec extra_cards(collection(), collection()) :: non_neg_integer()
  def extra_cards(your_collection, their_collection) do
    your_collection
    |> MapSet.difference(their_collection)
    |> MapSet.size()
  end

  @spec boring_cards([collection()]) :: [card()]
  def boring_cards([]), do: []

  def boring_cards(collections) do
    collections
    |> Enum.reduce(fn map_set, acc ->
      MapSet.intersection(acc, map_set)
    end)
    |> MapSet.to_list()
    |> Enum.sort()
  end

  @spec total_cards([collection()]) :: non_neg_integer()
  def total_cards(collections) do
    collections
    |> Enum.reduce([], fn map_set, acc ->
      Enum.concat(acc, MapSet.to_list(map_set))
    end)
    |> MapSet.new()
    |> MapSet.size()
  end

  @spec split_shiny_cards(collection()) :: {[card()], [card()]}
  def split_shiny_cards(collection) do
    shiny_cards =
      collection
      |> MapSet.filter(&String.starts_with?(&1, "Shiny"))
      |> MapSet.to_list()
      |> Enum.sort()

    cards =
      collection
      |> MapSet.filter(&(not String.starts_with?(&1, "Shiny")))
      |> MapSet.to_list()
      |> Enum.sort()

    {shiny_cards, cards}
  end
end
