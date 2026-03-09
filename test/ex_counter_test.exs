defmodule ExCounterTest do
  use ExUnit.Case
  doctest ExCounter

  test "greets the world" do
    assert ExCounter.hello() == :world
  end
end
