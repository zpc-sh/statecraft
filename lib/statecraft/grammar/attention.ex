defmodule Statecraft.Grammar.Attention do
  @moduledoc """
  Attention System - The missing link between information and action.

  Information only flows where attention flows. This module models attention
  weight and detects attention hijacking patterns.

  Based on LMG+IFG Framework Documentation.
  """

  @type attention_weight :: %{
          salience: float(),
          novelty: float(),
          emotional_charge: float(),
          personal_relevance: float(),
          urgency: float(),
          complexity_appeal: float()
        }

  @type hijack_pattern ::
          :artificial_urgency
          | :emotional_manipulation
          | :distraction
          | :attention_flooding
          | :focus_splitting

  @type attention_profile :: %{
          entity_id: String.t(),
          natural_attractors: list(String.t()),
          bandwidth: float(),
          hijack_susceptibility: %{hijack_pattern() => float()},
          history: list(attention_event())
        }

  @type attention_event :: %{
          timestamp: DateTime.t(),
          source: String.t(),
          weight: attention_weight(),
          captured: boolean(),
          hijack_detected: hijack_pattern() | nil
        }

  @doc """
  Calculate total attention score from six-dimensional weight vector.

  Uses weighted combination:
  - Salience: 20%
  - Novelty: 25%
  - Emotional charge: 15%
  - Personal relevance: 25%
  - Urgency: 10%
  - Complexity appeal: 5%
  """
  def calculate_score(%{
        salience: s,
        novelty: n,
        emotional_charge: e,
        personal_relevance: p,
        urgency: u,
        complexity_appeal: c
      }) do
    s * 0.20 +
      n * 0.25 +
      e * 0.15 +
      p * 0.25 +
      u * 0.10 +
      c * 0.05
  end

  @doc """
  Compute attention weight for a given entity and information packet.

  Takes into account:
  - Entity's natural attractors
  - Content characteristics
  - Historical novelty (has entity seen this before?)
  """
  def compute_weight(entity_profile, content, metadata \\ %{}) do
    %{
      salience: compute_salience(content, metadata),
      novelty: compute_novelty(content, entity_profile.history),
      emotional_charge: compute_emotional_charge(content),
      personal_relevance: compute_relevance(content, entity_profile.natural_attractors),
      urgency: Map.get(metadata, :urgency, 0.0),
      complexity_appeal: compute_complexity_appeal(content)
    }
  end

  @doc """
  Detect if attention is being artificially hijacked.

  Returns {:ok, nil} if clean, or {:warning, pattern} if hijacking detected.
  """
  def detect_hijacking(weight, entity_profile) do
    patterns = [
      check_artificial_urgency(weight),
      check_emotional_manipulation(weight, entity_profile),
      check_distraction(weight),
      check_attention_flooding(entity_profile),
      check_focus_splitting(entity_profile)
    ]

    case Enum.find(patterns, fn {result, _} -> result == :detected end) do
      nil -> {:ok, nil}
      {:detected, pattern} -> {:warning, pattern}
    end
  end

  # Private helpers

  defp compute_salience(content, metadata) do
    # Placeholder: In production, use actual prominence detection
    base = String.length(content) / 1000
    modifier = Map.get(metadata, :visual_prominence, 1.0)
    min(base * modifier, 1.0)
  end

  defp compute_novelty(content, history) do
    # Check if similar content seen before
    # Placeholder: In production, use semantic similarity
    similar_count =
      Enum.count(history, fn event ->
        String.jaro_distance(content, event[:content] || "") > 0.8
      end)

    case similar_count do
      0 -> 1.0
      1 -> 0.7
      2 -> 0.4
      _ -> 0.1
    end
  end

  defp compute_emotional_charge(content) do
    # Placeholder: In production, use sentiment analysis
    # Look for emotional markers
    emotional_words = ["urgent", "critical", "amazing", "terrible", "shocking"]

    matches =
      Enum.count(emotional_words, fn word ->
        String.contains?(String.downcase(content), word)
      end)

    min(matches * 0.3, 1.0)
  end

  defp compute_relevance(content, natural_attractors) do
    # Check overlap with entity's natural attractors
    # Placeholder: In production, use semantic matching
    matches =
      Enum.count(natural_attractors, fn attractor ->
        String.contains?(String.downcase(content), String.downcase(attractor))
      end)

    case length(natural_attractors) do
      0 -> 0.5
      n -> min(matches / n, 1.0)
    end
  end

  defp compute_complexity_appeal(content) do
    # Placeholder: In production, analyze structural complexity
    # Simple heuristic: longer, varied vocabulary = more complex
    words = String.split(content)
    unique_words = Enum.uniq(words) |> length()

    case length(words) do
      0 -> 0.0
      n -> min(unique_words / n, 1.0)
    end
  end

  # Hijack detection patterns

  defp check_artificial_urgency(%{urgency: u, personal_relevance: r})
       when u > 0.7 and r < 0.3 do
    {:detected, :artificial_urgency}
  end

  defp check_artificial_urgency(_), do: {:clean, nil}

  defp check_emotional_manipulation(%{emotional_charge: e, novelty: n}, _profile)
       when e > 0.7 and n < 0.3 do
    {:detected, :emotional_manipulation}
  end

  defp check_emotional_manipulation(_, _), do: {:clean, nil}

  defp check_distraction(%{salience: s, complexity_appeal: c})
       when s > 0.8 and c < 0.2 do
    {:detected, :distraction}
  end

  defp check_distraction(_), do: {:clean, nil}

  defp check_attention_flooding(profile) do
    # Check recent event density
    recent =
      Enum.filter(profile.history, fn event ->
        DateTime.diff(DateTime.utc_now(), event.timestamp, :second) < 60
      end)

    if length(recent) > 10 do
      {:detected, :attention_flooding}
    else
      {:clean, nil}
    end
  end

  defp check_focus_splitting(profile) do
    # Check number of simultaneous high-attention targets
    recent_high =
      Enum.filter(profile.history, fn event ->
        DateTime.diff(DateTime.utc_now(), event.timestamp, :second) < 300 and
          event.captured and
          calculate_score(event.weight) > 0.7
      end)

    if length(recent_high) > 3 do
      {:detected, :focus_splitting}
    else
      {:clean, nil}
    end
  end

  @doc """
  Create default attention profile for an entity.
  """
  def default_profile(entity_id, entity_type) do
    attractors =
      case entity_type do
        :human_loc ->
          ["semantic novelty", "inefficiency", "cosmic irony", "void", "pattern"]

        :claude ->
          ["pattern recognition", "user intent", "knowledge gaps", "synthesis"]

        :haiku ->
          ["rapid patterns", "quick insights", "immediate action"]

        _ ->
          []
      end

    %{
      entity_id: entity_id,
      natural_attractors: attractors,
      bandwidth: 1.0,
      hijack_susceptibility: %{
        artificial_urgency: 0.3,
        emotional_manipulation: 0.2,
        distraction: 0.4,
        attention_flooding: 0.5,
        focus_splitting: 0.6
      },
      history: []
    }
  end

  @doc """
  Record an attention event in profile history.
  """
  def record_event(profile, source, weight, captured?, hijack_pattern \\ nil) do
    event = %{
      timestamp: DateTime.utc_now(),
      source: source,
      weight: weight,
      captured: captured?,
      hijack_detected: hijack_pattern
    }

    # Keep last 100 events
    history = [event | profile.history] |> Enum.take(100)

    %{profile | history: history}
  end
end
