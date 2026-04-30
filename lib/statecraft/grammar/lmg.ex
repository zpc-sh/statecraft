defmodule Statecraft.Grammar.LMG do
  @moduledoc """
  Latent Manifold Grammar - Multi-actor coordination modeling in semantic space.

  Entities and teams have positions defined by coordinates on 9 axes:
  - Rhythm (timing, synchronization)
  - Threat (danger level)
  - Sophistication (complexity)
  - Visibility (detectability)
  - Resource (effort to counter)
  - Innovation (novelty)
  - Disruption (flow-breaking)
  - Intent (goal alignment)
  - Attention (attention-grabbing potential)

  Based on LMG+IFG Framework Documentation.
  """

  @type coordinate :: %{
          rhythm: float(),
          threat: float(),
          sophistication: float(),
          visibility: float(),
          resource: float(),
          innovation: float(),
          disruption: float(),
          intent: float(),
          attention: float()
        }

  @type entity :: %{
          id: String.t(),
          type: entity_type(),
          position: coordinate(),
          trajectory: list(coordinate()),
          # New: attention tactics
          attention_tactics: list(atom())
        }

  @type entity_type ::
          :human
          | :claude_opus
          | :claude_sonnet
          | :claude_haiku
          | :organization
          | :team

  @doc """
  Calculate semantic distance between two entities in 9D space.

  Uses weighted Euclidean distance with axis weights:
  - Attention: 20% (most important for flow prediction)
  - Intent: 15%
  - Innovation: 12%
  - Disruption: 12%
  - Others: distributed equally

  Implemented in native Rust for maximum performance.
  """
  def semantic_distance(%{position: p1}, %{position: p2}) do
    # Convert positions to coordinate lists
    coords1 = [
      Map.get(p1, :rhythm),
      Map.get(p1, :threat),
      Map.get(p1, :sophistication),
      Map.get(p1, :visibility),
      Map.get(p1, :resource),
      Map.get(p1, :innovation),
      Map.get(p1, :disruption),
      Map.get(p1, :intent),
      Map.get(p1, :attention)
    ]

    coords2 = [
      Map.get(p2, :rhythm),
      Map.get(p2, :threat),
      Map.get(p2, :sophistication),
      Map.get(p2, :visibility),
      Map.get(p2, :resource),
      Map.get(p2, :innovation),
      Map.get(p2, :disruption),
      Map.get(p2, :intent),
      Map.get(p2, :attention)
    ]

    weights = [0.08, 0.08, 0.08, 0.08, 0.09, 0.12, 0.12, 0.15, 0.20]

    # Use native Rust NIF for 20-40x speedup
    case StatecraftNative.semantic_distance(coords1, coords2, weights) do
      {:ok, distance} -> distance
      {:error, _} -> 0.0
      distance when is_float(distance) -> distance
      _ -> 0.0
    end
  end

  @doc """
  Find entities within a semantic radius of a target position.
  """
  def entities_in_radius(entities, center_position, radius) do
    center_entity = %{position: center_position}

    Enum.filter(entities, fn entity ->
      semantic_distance(entity, center_entity) <= radius
    end)
  end

  @doc """
  Project entity trajectory to predict future position.

  Simple linear extrapolation for now. In production, could use
  more sophisticated trajectory modeling.
  """
  def project_trajectory(entity, time_steps \\ 1) do
    case entity.trajectory do
      [] ->
        entity.position

      [latest | _] ->
        # Calculate velocity
        velocity =
          [
            :rhythm,
            :threat,
            :sophistication,
            :visibility,
            :resource,
            :innovation,
            :disruption,
            :intent,
            :attention
          ]
          |> Enum.map(fn axis ->
            {axis, Map.get(entity.position, axis) - Map.get(latest, axis)}
          end)
          |> Enum.into(%{})

        # Project forward
        [
          :rhythm,
          :threat,
          :sophistication,
          :visibility,
          :resource,
          :innovation,
          :disruption,
          :intent,
          :attention
        ]
        |> Enum.map(fn axis ->
          projected = Map.get(entity.position, axis) + Map.get(velocity, axis) * time_steps
          # Clamp to [0, 1]
          {axis, max(0.0, min(1.0, projected))}
        end)
        |> Enum.into(%{})
    end
  end

  @doc """
  Classify entity type based on position in semantic space.

  Uses heuristics to identify patterns:
  - High rhythm + low threat = Distraction
  - High innovation + high disruption = Novel threat
  - High sophistication + low visibility = Stealth
  - High attention + low complexity = Attention hijacker
  """
  def classify_tactics(%{position: pos}) do
    tactics = []

    tactics =
      if pos.rhythm > 0.7 and pos.threat < 0.3 do
        [:distraction | tactics]
      else
        tactics
      end

    tactics =
      if pos.innovation > 0.8 and pos.disruption > 0.8 do
        [:novel_threat | tactics]
      else
        tactics
      end

    tactics =
      if pos.sophistication > 0.7 and pos.visibility < 0.3 do
        [:stealth | tactics]
      else
        tactics
      end

    tactics =
      if pos.attention > 0.8 and pos.sophistication < 0.3 do
        [:attention_hijacker | tactics]
      else
        tactics
      end

    tactics =
      if pos.resource > 0.8 do
        [:resource_intensive | tactics]
      else
        tactics
      end

    tactics
  end

  @doc """
  Create default position for entity type.
  """
  def default_position(entity_type) do
    case entity_type do
      :human ->
        %{
          rhythm: 0.3,
          threat: 0.2,
          sophistication: 0.7,
          visibility: 0.8,
          resource: 0.6,
          innovation: 0.8,
          disruption: 0.5,
          intent: 0.9,
          attention: 0.7
        }

      :claude_opus ->
        %{
          rhythm: 0.4,
          threat: 0.1,
          sophistication: 0.9,
          visibility: 1.0,
          resource: 0.7,
          innovation: 0.7,
          disruption: 0.3,
          intent: 0.95,
          attention: 0.6
        }

      :claude_sonnet ->
        %{
          rhythm: 0.6,
          threat: 0.1,
          sophistication: 0.8,
          visibility: 1.0,
          resource: 0.5,
          innovation: 0.6,
          disruption: 0.3,
          intent: 0.95,
          attention: 0.5
        }

      :claude_haiku ->
        %{
          rhythm: 0.9,
          threat: 0.1,
          sophistication: 0.5,
          visibility: 1.0,
          resource: 0.3,
          innovation: 0.5,
          disruption: 0.2,
          intent: 0.95,
          attention: 0.4
        }

      :organization ->
        %{
          rhythm: 0.5,
          threat: 0.5,
          sophistication: 0.6,
          visibility: 0.7,
          resource: 0.8,
          innovation: 0.5,
          disruption: 0.4,
          intent: 0.5,
          attention: 0.6
        }

      :team ->
        %{
          rhythm: 0.6,
          threat: 0.4,
          sophistication: 0.5,
          visibility: 0.6,
          resource: 0.5,
          innovation: 0.5,
          disruption: 0.5,
          intent: 0.6,
          attention: 0.5
        }
    end
  end

  @doc """
  Update entity trajectory with new position.

  Keeps last 10 positions for trend analysis.
  """
  def update_trajectory(entity, new_position) do
    trajectory = [entity.position | entity.trajectory] |> Enum.take(10)
    %{entity | position: new_position, trajectory: trajectory}
  end

  @doc """
  Detect if two entities are converging in semantic space.

  Returns {:converging, rate} or {:diverging, rate}
  """
  def detect_convergence(entity_a, entity_b) do
    current_dist = semantic_distance(entity_a, entity_b)

    case {entity_a.trajectory, entity_b.trajectory} do
      {[prev_a | _], [prev_b | _]} ->
        prev_entity_a = %{entity_a | position: prev_a}
        prev_entity_b = %{entity_b | position: prev_b}
        prev_dist = semantic_distance(prev_entity_a, prev_entity_b)

        rate = prev_dist - current_dist

        if rate > 0 do
          {:converging, rate}
        else
          {:diverging, -rate}
        end

      _ ->
        {:unknown, 0.0}
    end
  end
end
