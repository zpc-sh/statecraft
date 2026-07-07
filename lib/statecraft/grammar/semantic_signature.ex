defmodule Statecraft.Grammar.SemanticSignature do
  @moduledoc """
  Semantic Signatures - Information fingerprinting that persists across transformations.

  Information has a "semantic fingerprint" that persists even when transformed across:
  - Different substrates (human → AI → organization)
  - Different mediums (text → behavior → action)
  - Different forms (data → tactics → patterns)

  Based on LMG+IFG Framework Documentation.
  """

  @type signature :: %{
          id: String.t(),
          core_pattern: vector(),
          resonance_profile: resonance(),
          mutation_tolerance: float(),
          origin: origin_metadata()
        }

  @type vector :: list(float())

  @type resonance :: %{
          key_concepts: list(String.t()),
          emotional_tone: float(),
          complexity: float()
        }

  @type origin_metadata :: %{
          source: String.t(),
          timestamp: DateTime.t(),
          context: map()
        }

  @doc """
  Generate semantic signature from content.

  In production, this would use actual embedding models.
  For now, using heuristic extraction.
  """
  def generate(content, source, context \\ %{}) do
    %{
      id: generate_id(content),
      core_pattern: extract_vector(content),
      resonance_profile: extract_resonance(content),
      mutation_tolerance: 0.7,
      # Default: 70% similarity required
      origin: %{
        source: source,
        timestamp: DateTime.utc_now(),
        context: context
      }
    }
  end

  @doc """
  Calculate similarity between two signatures.

  Considers:
  - Pattern vector similarity (70% weight)
  - Resonance profile similarity (30% weight)

  Returns score 0.0-1.0
  """
  def similarity(sig_a, sig_b) do
    pattern_sim = vector_similarity(sig_a.core_pattern, sig_b.core_pattern)
    resonance_sim = resonance_similarity(sig_a.resonance_profile, sig_b.resonance_profile)

    pattern_sim * 0.7 + resonance_sim * 0.3
  end

  @doc """
  Check if two signatures match within mutation tolerance.
  """
  def matches?(sig_a, sig_b) do
    sim = similarity(sig_a, sig_b)
    tolerance = min(sig_a.mutation_tolerance, sig_b.mutation_tolerance)
    sim >= tolerance
  end

  @doc """
  Find similar signatures in a library.

  Returns list of {signature, similarity_score} sorted by similarity.
  """
  def find_similar(target, library, threshold \\ 0.6) do
    library
    |> Enum.map(fn sig ->
      {sig, similarity(target, sig)}
    end)
    |> Enum.filter(fn {_sig, score} -> score >= threshold end)
    |> Enum.sort_by(fn {_sig, score} -> score end, :desc)
  end

  @doc """
  Mutate signature to reflect transformation.

  When information passes through an entity, it may be transformed
  but the signature can evolve to track it.
  """
  def mutate(signature, transformation) do
    case transformation do
      :human_to_ai ->
        # Slight increase in complexity, slight formalization
        %{
          signature
          | core_pattern: adjust_vector(signature.core_pattern, [0.1, 0.1, 0.05]),
            resonance_profile: %{
              signature.resonance_profile
              | complexity: min(signature.resonance_profile.complexity + 0.1, 1.0),
                emotional_tone: signature.resonance_profile.emotional_tone * 0.9
            }
        }

      :ai_to_human ->
        # Slight informalization, possible emotional increase
        %{
          signature
          | core_pattern: adjust_vector(signature.core_pattern, [-0.05, 0.05, 0.0]),
            resonance_profile: %{
              signature.resonance_profile
              | complexity: max(signature.resonance_profile.complexity - 0.1, 0.0),
                emotional_tone: min(signature.resonance_profile.emotional_tone + 0.1, 1.0)
            }
        }

      :abstraction ->
        # Increase complexity, reduce specificity
        %{
          signature
          | core_pattern: generalize_vector(signature.core_pattern),
            resonance_profile: %{
              signature.resonance_profile
              | complexity: min(signature.resonance_profile.complexity + 0.2, 1.0)
            }
        }

      :concretization ->
        # Decrease abstraction, add specificity
        %{
          signature
          | core_pattern: specialize_vector(signature.core_pattern),
            resonance_profile: %{
              signature.resonance_profile
              | complexity: max(signature.resonance_profile.complexity - 0.15, 0.0)
            }
        }

      _ ->
        signature
    end
  end

  # Private helpers

  defp generate_id(content) do
    :crypto.hash(:sha256, content)
    |> Base.encode16(case: :lower)
    |> String.slice(0, 16)
  end

  defp extract_vector(content) do
    # Placeholder: In production, use actual embedding model
    # For now, simple heuristic features
    words = String.split(String.downcase(content))
    unique = Enum.uniq(words)

    [
      # Length feature
      min(String.length(content) / 1000, 1.0),
      # Vocabulary diversity
      length(unique) / max(length(words), 1),
      # Question presence
      if(String.contains?(content, "?"), do: 1.0, else: 0.0),
      # Technical terms (placeholder)
      count_technical_terms(content) / 10,
      # Emotional markers
      count_emotional_markers(content) / 10
    ]
  end

  defp extract_resonance(content) do
    words = String.split(String.downcase(content))

    %{
      key_concepts: extract_key_concepts(content),
      emotional_tone: compute_emotional_tone(content),
      complexity: length(Enum.uniq(words)) / max(length(words), 1)
    }
  end

  defp extract_key_concepts(content) do
    # Placeholder: In production, use NLP extraction
    # For now, extract longer words as proxy for concepts
    String.split(content)
    |> Enum.filter(fn word -> String.length(word) > 6 end)
    |> Enum.map(&String.downcase/1)
    |> Enum.uniq()
    |> Enum.take(5)
  end

  defp compute_emotional_tone(content) do
    # Placeholder: sentiment analysis
    emotional_words = [
      "love",
      "hate",
      "fear",
      "joy",
      "anger",
      "sad",
      "happy",
      "terrible",
      "amazing"
    ]

    matches =
      Enum.count(emotional_words, fn word ->
        String.contains?(String.downcase(content), word)
      end)

    min(matches * 0.2, 1.0)
  end

  defp count_technical_terms(content) do
    # Placeholder
    technical = ["algorithm", "system", "process", "framework", "protocol", "implementation"]

    Enum.count(technical, fn term ->
      String.contains?(String.downcase(content), term)
    end)
  end

  defp count_emotional_markers(content) do
    # Placeholder
    markers = ["!", "?", "...", "wow", "amazing", "terrible", "critical", "urgent"]

    Enum.count(markers, fn marker ->
      String.contains?(String.downcase(content), marker)
    end)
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

  defp resonance_similarity(r1, r2) do
    # Jaccard similarity for key concepts
    concepts1 = MapSet.new(r1.key_concepts)
    concepts2 = MapSet.new(r2.key_concepts)

    intersection = MapSet.intersection(concepts1, concepts2) |> MapSet.size()
    union = MapSet.union(concepts1, concepts2) |> MapSet.size()

    concept_sim = if union == 0, do: 0.0, else: intersection / union

    # Emotional tone similarity
    tone_sim = 1.0 - abs(r1.emotional_tone - r2.emotional_tone)

    # Complexity similarity
    complexity_sim = 1.0 - abs(r1.complexity - r2.complexity)

    # Weighted combination
    concept_sim * 0.5 + tone_sim * 0.25 + complexity_sim * 0.25
  end

  defp adjust_vector(vector, adjustments) do
    Enum.zip(vector, adjustments ++ List.duplicate(0.0, length(vector)))
    |> Enum.map(fn {v, adj} -> max(0.0, min(1.0, v + adj)) end)
  end

  defp generalize_vector(vector) do
    # Smooth out specificity
    Enum.map(vector, fn v -> v * 0.8 + 0.1 end)
  end

  defp specialize_vector(vector) do
    # Increase specificity
    Enum.map(vector, fn v ->
      if v > 0.5, do: min(v * 1.2, 1.0), else: max(v * 0.8, 0.0)
    end)
  end
end
