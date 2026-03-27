defmodule Statecraft.Orbital.PhysicsTest do
  use ExUnit.Case, async: true
  alias Statecraft.Orbital.Physics

  describe "calculate_influence/2" do
    setup do
      body = %{
        influence_baseline: 100.0,
        reference_distance: 10.0,
        decay_length: 50.0
      }

      {:ok, body: body}
    end

    test "returns baseline when distance is 0", %{body: body} do
      assert Physics.calculate_influence(body, 0) == 100.0
    end

    test "calculates correct influence at reference distance", %{body: body} do
      # At reference distance (10), inverse_square = 100 * (10/10)^2 = 100
      # exponential_decay = exp(-10/50) = exp(-0.2) ≈ 0.81873
      # expected = 100 * 0.81873 = 81.873
      expected = 100.0 * :math.exp(-10.0 / 50.0)
      assert_in_delta Physics.calculate_influence(body, 10.0), expected, 0.0001
    end

    test "calculates correct influence at a longer distance", %{body: body} do
      # At distance 20: inverse_square = 100 * (10/20)^2 = 100 * 0.25 = 25
      # exponential_decay = exp(-20/50) = exp(-0.4) ≈ 0.67032
      # expected = 25 * 0.67032 = 16.758
      expected = 25.0 * :math.exp(-20.0 / 50.0)
      assert_in_delta Physics.calculate_influence(body, 20.0), expected, 0.0001
    end

    test "returns expected small value at very large distance", %{body: body} do
      # distance = 1000
      # inverse square = 100 * (10/1000)^2 = 100 * 0.0001 = 0.01
      # exp decay = exp(-1000/50) = exp(-20) ≈ 2e-9
      # expected ≈ 2e-11
      expected = 100.0 * :math.pow(10.0 / 1000.0, 2) * :math.exp(-1000.0 / 50.0)
      assert_in_delta Physics.calculate_influence(body, 1000.0), expected, 0.0001
    end
  end
end
