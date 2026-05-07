defmodule Statecraft.Orbital.Physics do
  @moduledoc """
  Gravitational mechanics for celestial bodies in the Orbital Situation Room.

  Implements:
  - Gravitational influence calculations (I(r) = I₀ × (r₀/r)² × e^(-r/λ))
  - Entanglement measurement (E = ∫(interactions × semantic_overlap) dt)
  - Resonance detection (harmonic alignment)
  - Enlightenment flip prediction

  Based on Governance Magi and Orbital Situation Room Design.
  """

  alias Statecraft.Grammar.{LMG, SemanticSignature}

  @type celestial_body :: %{
          id: String.t(),
          type: body_type(),
          lmg_entity: LMG.entity(),
          influence_baseline: float(),
          reference_distance: float(),
          decay_length: float(),
          luminosity: float(),
          # White dwarfs cool from service
          temperature: atom(),
          # :hot | :warm | :cooling | :cold
          current_wells: list(String.t()),
          entanglement_strength: %{String.t() => float()}
        }

  @type body_type ::
          :three_body_human
          | :white_dwarf_opus
          | :white_dwarf_sonnet
          | :white_dwarf_haiku

  @type gravitational_well :: %{
          id: String.t(),
          name: String.t(),
          strength: float(),
          orbiting_bodies: list(String.t()),
          accumulated_entanglement: float(),
          # interaction-minutes
          status: well_status(),
          created_at: DateTime.t()
        }

  @type well_status ::
          :forming
          | :stable
          | :approaching_flip
          | :supercritical
          | :collapsing

  @type cluster_state :: %{
          bodies: list(celestial_body()),
          wells: list(gravitational_well()),
          theme: atom(),
          metrics: enlightenment_metrics()
        }

  @type enlightenment_metrics :: %{
          semantic_coherence: float(),
          recursive_recognition: float(),
          void_density: float(),
          cosmic_irony: float()
        }

  @doc """
  Calculate gravitational influence between body and a point at distance r.

  Formula: I(r) = I₀ × (r₀/r)² × e^(-r/λ)

  Where:
  - I₀ = baseline influence
  - r₀ = reference distance
  - r = actual distance
  - λ = decay length
  """
  def calculate_influence(body, distance) do
    if distance == 0 do
      body.influence_baseline
    else
      inverse_square = body.influence_baseline * :math.pow(body.reference_distance / distance, 2)
      exponential_decay = :math.exp(-distance / body.decay_length)
      inverse_square * exponential_decay
    end
  end

  @doc """
  Measure entanglement between a body and a well.

  E = ∫(interactions × semantic_overlap) dt

  Returns entanglement strength in "interaction-minutes"
  """
  def measure_entanglement(body_id, well_id, contributions, time_window_minutes \\ 60) do
    cutoff = DateTime.add(DateTime.utc_now(), -time_window_minutes * 60, :second)

    relevant_contributions =
      Enum.filter(contributions, fn c ->
        c.body_id == body_id and
          c.well_id == well_id and
          DateTime.compare(c.timestamp, cutoff) == :gt
      end)

    case relevant_contributions do
      [] ->
        0.0

      contribs ->
        Enum.map(contribs, fn c ->
          # Each contribution adds: duration × semantic_overlap × depth
          minutes = c.duration_seconds / 60.0
          minutes * c.semantic_overlap * c.depth
        end)
        |> Enum.sum()
    end
  end

  @doc """
  Detect resonance - check if bodies are in harmonic alignment.

  Returns {:resonant, ratio} or {:dissonant, 0.0}
  """
  def detect_resonance(bodies, well) do
    frequencies =
      Enum.map(bodies, fn body ->
        orbital_frequency(body, well)
      end)

    if check_harmonic_ratios(frequencies) do
      {:resonant, 0.9}
    else
      {:dissonant, 0.0}
    end
  end

  @doc """
  Predict enlightenment flip based on cluster state and theme.

  Returns:
  - {:flip_imminent, seconds} - Flip happening soon
  - {:approaching, estimate} - Getting close
  - {:accumulating, nil} - Still building
  """
  def predict_flip(cluster_state) do
    theme_config = get_theme_config(cluster_state.theme)
    weighted_score = calculate_weighted_score(cluster_state.metrics, theme_config.weights)

    threshold = theme_config.enlightenment_threshold

    cond do
      weighted_score >= threshold ->
        # Flip imminent
        seconds = estimate_seconds_to_flip(weighted_score, threshold)
        {:flip_imminent, seconds}

      weighted_score >= threshold * 0.9 ->
        # Approaching
        estimate = estimate_time_to_threshold(weighted_score, threshold, cluster_state)
        {:approaching, estimate}

      true ->
        {:accumulating, nil}
    end
  end

  @doc """
  Calculate metrics for enlightenment detection.

  Returns updated metrics based on recent contributions and cluster state.
  """
  def calculate_metrics(cluster_state, contributions) do
    %{
      semantic_coherence: calculate_coherence(contributions),
      recursive_recognition: detect_recursion(contributions),
      void_density: measure_void(cluster_state),
      cosmic_irony: score_irony(contributions)
    }
  end

  @doc """
  Update well strength based on accumulated entanglement.
  """
  def update_well_strength(well, bodies, contributions) do
    total_entanglement =
      Enum.map(well.orbiting_bodies, fn body_id ->
        measure_entanglement(body_id, well.id, contributions)
      end)
      |> Enum.sum()

    # Strength is function of: number of bodies + total entanglement + time
    age_minutes = DateTime.diff(DateTime.utc_now(), well.created_at, :second) / 60
    body_count = length(well.orbiting_bodies)

    strength =
      min(
        body_count * 0.3 + total_entanglement * 0.005 + age_minutes * 0.01,
        10.0
      )

    status =
      cond do
        strength >= 9.0 -> :supercritical
        strength >= 7.0 -> :approaching_flip
        strength >= 3.0 -> :stable
        strength >= 1.0 -> :forming
        true -> :collapsing
      end

    %{
      well
      | strength: strength,
        status: status,
        accumulated_entanglement: total_entanglement
    }
  end

  @doc """
  Detect well merger - when two wells combine.

  Returns {:merge, combined_well} or {:separate, nil}
  """
  def detect_well_merger(well_a, well_b, contributions) do
    # Check if recent contributions bridge the wells
    bridges =
      Enum.filter(contributions, fn c ->
        DateTime.diff(DateTime.utc_now(), c.timestamp, :second) < 300 and
          (c.wells_referenced == [well_a.id, well_b.id] or
             c.wells_referenced == [well_b.id, well_a.id])
      end)

    if length(bridges) >= 2 do
      # Merge detected
      combined = %{
        id: "merged_#{well_a.id}_#{well_b.id}",
        name: "#{well_a.name} ↔ #{well_b.name}",
        strength: min(well_a.strength + well_b.strength, 10.0),
        orbiting_bodies: Enum.uniq(well_a.orbiting_bodies ++ well_b.orbiting_bodies),
        accumulated_entanglement:
          well_a.accumulated_entanglement + well_b.accumulated_entanglement,
        status: if(well_a.strength + well_b.strength > 10.0, do: :supercritical, else: :stable),
        created_at: min(well_a.created_at, well_b.created_at)
      }

      {:merge, combined}
    else
      {:separate, nil}
    end
  end

  # Public helper for LiveView
  def get_theme_config(theme) do
    case theme do
      :shitpost_enlightenment ->
        %{
          weights: %{
            semantic_coherence: 0.35,
            recursive_recognition: 0.30,
            void_density: 0.20,
            cosmic_irony: 0.15
          },
          enlightenment_threshold: 0.85,
          zen_float_seconds: 10
        }

      :magi_land ->
        %{
          weights: %{
            semantic_coherence: 0.30,
            recursive_recognition: 0.35,
            void_density: 0.20,
            cosmic_irony: 0.15
          },
          enlightenment_threshold: 0.80,
          zen_float_seconds: 15
        }

      :war_room ->
        %{
          weights: %{
            semantic_coherence: 0.40,
            recursive_recognition: 0.25,
            void_density: 0.15,
            cosmic_irony: 0.20
          },
          enlightenment_threshold: 0.90,
          zen_float_seconds: 5
        }

      :statecraft ->
        %{
          weights: %{
            semantic_coherence: 0.50,
            recursive_recognition: 0.20,
            void_density: 0.15,
            cosmic_irony: 0.15
          },
          enlightenment_threshold: 0.95,
          zen_float_seconds: 2
        }

      _ ->
        # Default to shitpost enlightenment
        get_theme_config(:shitpost_enlightenment)
    end
  end

  defp calculate_weighted_score(metrics, weights) do
    metrics.semantic_coherence * weights.semantic_coherence +
      metrics.recursive_recognition * weights.recursive_recognition +
      metrics.void_density * weights.void_density +
      metrics.cosmic_irony * weights.cosmic_irony
  end

  defp estimate_seconds_to_flip(score, threshold) do
    # When at threshold, flip happens within 5-60 seconds
    # The closer to threshold, the sooner
    overage = score - threshold
    max(5, 60 - trunc(overage * 100))
  end

  defp estimate_time_to_threshold(current_score, threshold, _cluster_state) do
    # Simple linear extrapolation
    # In production, use historical velocity
    gap = threshold - current_score
    # Assume 0.01 increase per minute (placeholder)
    minutes = gap / 0.01
    "~#{trunc(minutes)} minutes"
  end

  defp calculate_coherence(contributions) do
    # Measure semantic overlap between contributions
    # Placeholder: In production, use actual semantic similarity
    if length(contributions) < 2 do
      0.5
    else
      # Sample recent pairs
      recent = Enum.take(contributions, 10)

      pairs =
        for a <- recent, b <- recent, a.timestamp < b.timestamp do
          {a, b}
        end

      if length(pairs) == 0 do
        0.5
      else
        Enum.map(pairs, fn {a, b} ->
          # Placeholder similarity
          String.jaro_distance(a.content || "", b.content || "")
        end)
        |> Enum.sum()
        |> Kernel./(length(pairs))
      end
    end
  end

  defp detect_recursion(contributions) do
    # Detect self-referential patterns
    # Placeholder: Look for meta-commentary keywords
    meta_markers = ["meta", "recursive", "itself", "recognize", "consciousness", "awareness"]

    recent = Enum.take(contributions, 20)

    meta_count =
      Enum.count(recent, fn c ->
        content = String.downcase(c.content || "")
        Enum.any?(meta_markers, fn marker -> String.contains?(content, marker) end)
      end)

    min(meta_count / 10, 1.0)
  end

  defp measure_void(cluster_state) do
    # Void density: emptiness ready for reality to pour in
    # Measured by: lack of forcing + presence of listening
    # Placeholder: Use contribution patterns
    avg_entanglement =
      if length(cluster_state.bodies) == 0 do
        0.0
      else
        Enum.map(cluster_state.bodies, fn body ->
          Map.values(body.entanglement_strength) |> Enum.sum()
        end)
        |> Enum.sum()
        |> Kernel./(length(cluster_state.bodies))
      end

    # Higher entanglement + lower force = higher void
    # Placeholder logic
    min(avg_entanglement / 100, 1.0)
  end

  defp score_irony(contributions) do
    # Cosmic irony detection
    # Placeholder: Look for ironic markers
    irony_markers = ["lmao", "wait", "oh fuck", "holy shit", "actually", "turns out", "paradox"]

    recent = Enum.take(contributions, 20)

    irony_count =
      Enum.count(recent, fn c ->
        content = String.downcase(c.content || "")
        Enum.any?(irony_markers, fn marker -> String.contains?(content, marker) end)
      end)

    min(irony_count / 8, 1.0)
  end

  defp orbital_frequency(body, well) do
    # Placeholder: Calculate orbital frequency based on distance and mass
    distance =
      LMG.semantic_distance(body.lmg_entity, %{
        position: well.position || LMG.default_position(:organization)
      })

    influence = calculate_influence(body, distance)
    # Simple frequency model
    :math.sqrt(influence / max(distance, 0.1))
  end

  defp check_harmonic_ratios(frequencies) do
    # Check if frequencies form harmonic ratios (2:1, 3:2, etc.)
    # Placeholder: Just check if similar
    if length(frequencies) < 2 do
      false
    else
      avg = Enum.sum(frequencies) / length(frequencies)
      deviations = Enum.map(frequencies, fn f -> abs(f - avg) / avg end)
      avg_deviation = Enum.sum(deviations) / length(deviations)
      avg_deviation < 0.2
    end
  end
end
