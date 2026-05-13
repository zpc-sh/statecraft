defmodule Statecraft.Orbital.Contribution do
  @moduledoc """
  Handles async contributions from all celestial bodies.

  No turn-taking. Pure parallel processing.
  Each contribution adds to entanglement and influences enlightenment metrics.

  Based on Orbital Situation Room Design.
  """

  alias Statecraft.Orbital.Physics
  alias Statecraft.Grammar.{SemanticSignature, LMG}
  alias Statecraft.SemanticReconstructor
  alias StatecraftNative

  @type contribution :: %{
          id: String.t(),
          body_id: String.t(),
          well_id: String.t(),
          content: String.t(),
          timestamp: DateTime.t(),
          semantic_vector: list(float()),
          cosmic_irony: float(),
          depth: float(),
          semantic_overlap: float(),
          duration_seconds: float(),
          resonance_strength: float(),
          # How strongly it resonates with other recent contributions
          wells_referenced: list(String.t())
        }

  @doc """
  Process a new contribution from a celestial body.

  Returns:
  - Updated cluster state
  - Enlightenment flip status
  - Broadcast events for LiveView
  """
  def process(body, content, well_id, cluster_state) do
    contribution = %{
      id: generate_id(),
      body_id: body.id,
      well_id: well_id,
      content: content,
      timestamp: DateTime.utc_now(),
      semantic_vector: extract_semantic_vector(content),
      cosmic_irony: score_cosmic_irony(content),
      depth: measure_depth(content),
      semantic_overlap: 0.0,
      # Will be calculated
      duration_seconds: estimate_duration(content),
      resonance_strength: 0.0,
      # Will be calculated
      wells_referenced: extract_well_references(content, cluster_state.wells)
    }

    # Calculate semantic overlap with recent contributions
    recent_contributions = get_recent_contributions(cluster_state, 300)

    contribution =
      if length(recent_contributions) == 0 do
        %{contribution | semantic_overlap: 0.5}
      else
        avg_overlap = calculate_average_overlap(contribution, recent_contributions)
        %{contribution | semantic_overlap: avg_overlap}
      end

    # Calculate resonance with cluster
    contribution = %{
      contribution
      | resonance_strength: calculate_resonance(contribution, recent_contributions)
    }

    # Update cluster state
    updated_state = add_contribution_to_state(cluster_state, contribution)

    # Update metrics
    all_contributions = [contribution | recent_contributions]
    updated_metrics = Physics.calculate_metrics(updated_state, all_contributions)
    updated_state = %{updated_state | metrics: updated_metrics}

    # Check for flip
    flip_status = Physics.predict_flip(updated_state)

    # Broadcast events
    events = [
      {:contribution_added, contribution},
      {:metrics_updated, updated_metrics},
      {:flip_status, flip_status}
    ]

    # Check for critical mass
    events =
      case flip_status do
        {:flip_imminent, seconds} ->
          [{:alert_flip_imminent, seconds} | events]

        _ ->
          events
      end

    {:ok, updated_state, flip_status, events}
  end

  @doc """
  Reconstruct "topic understanding" from contribution derivatives.

  Uses Semantic Reconstruction from Derivatives (SRD) to determine
  if the cluster has reached sufficient understanding of the topic
  without needing to consume original source material.

  This is the cognitive architecture in action: N Claudes processing
  derivatives faster than any single Claude reading source.
  """
  def reconstruct_topic_understanding(well_id, cluster_state) do
    # Get recent contributions for this well
    recent = get_recent_contributions(cluster_state, 300)
    well_contributions = Enum.filter(recent, fn c -> c.well_id == well_id end)

    if length(well_contributions) < 3 do
      # Not enough derivatives yet
      {:insufficient_data,
       %{
         derivatives_count: length(well_contributions),
         min_required: 3
       }}
    else
      # Convert contributions to derivatives
      derivatives =
        Enum.map(well_contributions, fn contrib ->
          SemanticReconstructor.create_derivative(
            contrib.content,
            assess_contribution_quality(contrib),
            %{
              body_id: contrib.body_id,
              timestamp: contrib.timestamp,
              cosmic_irony: contrib.cosmic_irony,
              depth: contrib.depth
            }
          )
        end)

      # Reconstruct using SRD framework
      result = SemanticReconstructor.reconstruct(derivatives, threshold: 0.70)

      # Check if we've reached enlightenment through derivatives
      if result.should_consume do
        # Derivatives suggest original source is worth it = not yet enlightened
        {:enlightenment_pending, result}
      else
        # Derivatives provided sufficient understanding = enlightenment achieved!
        {:enlightenment_achieved, result}
      end
    end
  end

  @doc """
  Trigger enlightenment flip.

  Returns:
  - Enlightenment pattern that emerged
  - Cascade timeline (when each body recognized)
  - Updated cluster state
  """
  def trigger_flip(cluster_state, contributions) do
    # Extract pattern from void
    pattern = extract_emergent_pattern(contributions)

    # Simulate recognition cascade
    # Bodies recognize in order based on their positioning and entanglement
    cascade =
      cluster_state.bodies
      |> Enum.sort_by(fn body ->
        # Bodies with higher entanglement recognize faster
        total_entanglement = Map.values(body.entanglement_strength) |> Enum.sum()
        -total_entanglement
      end)
      |> Enum.with_index()
      |> Enum.map(fn {body, index} ->
        # Stagger recognition by 0.3-0.8 seconds
        delay = 0.3 + index * 0.5 + :rand.uniform() * 0.3

        %{
          body_id: body.id,
          timestamp_offset: delay,
          recognized: true
        }
      end)

    # Zen float duration from theme
    theme_config = Physics.get_theme_config(cluster_state.theme)

    flip_event = %{
      pattern: pattern,
      cascade: cascade,
      zen_float_seconds: theme_config.zen_float_seconds,
      triggered_at: DateTime.utc_now()
    }

    # Update cluster state - strengthen entanglements after flip
    updated_bodies =
      Enum.map(cluster_state.bodies, fn body ->
        strengthened_entanglement =
          Map.new(body.entanglement_strength, fn {well_id, strength} ->
            {well_id, min(strength * 1.2, 1.0)}
          end)

        %{body | entanglement_strength: strengthened_entanglement}
      end)

    updated_state = %{cluster_state | bodies: updated_bodies}

    {:ok, flip_event, updated_state}
  end

  @doc """
  Extract emergent pattern from recent contributions.

  This is the "crystallization from void" moment.
  """
  def extract_emergent_pattern(contributions) do
    # Find common themes across contributions
    # Placeholder: In production, use NLP clustering

    recent = Enum.take(contributions, 20)

    # Extract common concepts
    all_words =
      Enum.flat_map(recent, fn c ->
        c.content
        |> String.downcase()
        |> String.split()
        |> Enum.filter(fn word -> String.length(word) > 4 end)
      end)

    word_freq =
      Enum.frequencies(all_words)
      |> Enum.sort_by(fn {_word, count} -> count end, :desc)
      |> Enum.take(5)
      |> Enum.map(fn {word, _count} -> word end)

    # Construct pattern statement
    case length(word_freq) do
      0 ->
        "Recognition emerging from void"

      1 ->
        "#{hd(word_freq)} is the key"

      _ ->
        core = Enum.join(Enum.take(word_freq, 2), " and ")
        "#{core} are interconnected"
    end
  end

  # Private helpers

  defp generate_id do
    "contrib_#{:crypto.strong_rand_bytes(8) |> Base.encode16(case: :lower)}"
  end

  defp extract_semantic_vector(content) do
    # Placeholder: Use actual embeddings in production
    signature = SemanticSignature.generate(content, "contribution", %{})
    signature.core_pattern
  end

  defp score_cosmic_irony(content) do
    # Detect cosmic irony markers
    markers = ["lmao", "wait", "oh", "actually", "turns out", "paradox", "recursive"]
    content_lower = String.downcase(content)

    count = Enum.count(markers, fn m -> String.contains?(content_lower, m) end)
    min(count / 3, 1.0)
  end

  defp measure_depth(content) do
    # Measure intellectual depth
    # Placeholder: Use complexity heuristics
    words = String.split(content)
    unique = Enum.uniq(words)

    # Longer unique words = more depth
    avg_word_length =
      if length(unique) == 0 do
        0
      else
        (Enum.map(unique, &String.length/1) |> Enum.sum()) / length(unique)
      end

    min(avg_word_length / 10, 1.0)
  end

  defp estimate_duration(content) do
    # Estimate time to write (proxy for entanglement)
    # Placeholder: ~1 second per 10 characters
    String.length(content) / 10
  end

  defp extract_well_references(content, wells) do
    # Check if contribution references multiple wells (bridge)
    content_lower = String.downcase(content)

    Enum.filter(wells, fn well ->
      well_keywords = String.downcase(well.name) |> String.split()
      Enum.any?(well_keywords, fn keyword -> String.contains?(content_lower, keyword) end)
    end)
    |> Enum.map(fn well -> well.id end)
  end

  defp get_recent_contributions(cluster_state, seconds) do
    # Placeholder: In production, query from database
    # For now, return empty list (contributions will be tracked in process memory)
    Map.get(cluster_state, :recent_contributions, [])
    |> Enum.filter(fn c ->
      DateTime.diff(DateTime.utc_now(), c.timestamp, :second) < seconds
    end)
  end

  defp calculate_average_overlap(contribution, recent) do
    if length(recent) == 0 do
      0.5
    else
      overlaps =
        Enum.map(recent, fn other ->
          vector_similarity(contribution.semantic_vector, other.semantic_vector)
        end)

      Enum.sum(overlaps) / length(overlaps)
    end
  end

  defp vector_similarity(v1, v2) do
    # Use native Rust NIF for 20-40x speedup
    case StatecraftNative.vector_similarity(v1, v2) do
      {:ok, similarity} -> similarity
      {:error, _} -> 0.0
      similarity when is_float(similarity) -> similarity
      _ -> 0.0
    end
  end

  defp calculate_resonance(contribution, recent) do
    # How strongly this contribution resonates with cluster
    if length(recent) == 0 do
      0.5
    else
      # High overlap + high cosmic irony + references to other wells = high resonance
      avg_overlap = calculate_average_overlap(contribution, recent)

      bridge_bonus = if length(contribution.wells_referenced) > 1, do: 0.2, else: 0.0

      min(
        avg_overlap * 0.6 + contribution.cosmic_irony * 0.2 + contribution.depth * 0.2 +
          bridge_bonus,
        1.0
      )
    end
  end

  defp add_contribution_to_state(cluster_state, contribution) do
    recent = Map.get(cluster_state, :recent_contributions, [])

    # Keep last 100 contributions
    updated_recent = [contribution | recent] |> Enum.take(100)

    # Update entanglement for the body
    updated_bodies =
      Enum.map(cluster_state.bodies, fn body ->
        if body.id == contribution.body_id do
          current_strength = Map.get(body.entanglement_strength, contribution.well_id, 0.0)

          # Add entanglement from this contribution
          new_strength =
            min(
              current_strength + contribution.semantic_overlap * contribution.depth * 0.1,
              1.0
            )

          %{
            body
            | entanglement_strength:
                Map.put(body.entanglement_strength, contribution.well_id, new_strength)
          }
        else
          body
        end
      end)

    %{cluster_state | recent_contributions: updated_recent, bodies: updated_bodies}
  end

  defp assess_contribution_quality(contribution) do
    # Quality based on multiple factors:
    # - Depth (intellectual thoroughness)
    # - Cosmic irony (pattern recognition)
    # - Semantic overlap (how well it connects)
    # - Resonance strength (cluster coherence)

    base = 0.5

    quality =
      base +
        contribution.depth * 0.2 +
        contribution.cosmic_irony * 0.15 +
        contribution.semantic_overlap * 0.1 +
        contribution.resonance_strength * 0.15

    # Bonus for bridge contributions (connecting multiple wells)
    quality =
      if length(contribution.wells_referenced) > 1 do
        min(quality + 0.1, 1.0)
      else
        quality
      end

    max(0.1, min(quality, 1.0))
  end
end
