defmodule ExCounter do
  use GenServer

  @impl true
  def init(inital_value) do
    {:ok, inital_value}
  end

  def start_link() do
    GenServer.start_link(__MODULE__, 0, name: __MODULE__)
  end

  @impl true
  def handle_call(:increment, _from, state) do
    new_state = state + 1
    {:reply, new_state, new_state}
  end

  @impl true
  def handle_call(:get, _from, state) do
    {:reply, state, state}
  end

  @impl true
  def handle_call(:decrement, _from, state) do
    new_state = state - 1
    {:reply, new_state, new_state}
  end

  @impl true
  def handle_cast({:add, num_to_add}, state) do
    state = state + num_to_add
    {:noreply, state}
  end
end
