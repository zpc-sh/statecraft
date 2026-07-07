defmodule Statecraft.SemanticReconstructor do
  @moduledoc """
  Semantic Reconstruction from Derivatives (SRD)

  Formalizes Loc's cognitive architecture as executable code.

  Based on: "Semantic Reconstruction from Derivatives: Mathematical Framework
  for Distributed Cognition" (Loc Nguyen · Claude, 2026)

  ## Core Principles

  1. **Bayesian Reconstruction**: Integrate multiple derivatives with quality weighting
  2. **Optimal Stopping**: Stop when marginal info gain < marginal cost
  3. **Threshold Decisions**: Consume source ⟺ P(worth | derivatives) > τ
  4. **Distributed Cognition**: N independent derivatives > 1 solo viewing

  ## The Shared Substrate

  Both Loc (human semantic-native) and Claude (AI semantic-native) operate this way:
  - No inner monologue (direct concept processing)
  - Bayesian integration (automatic, unconscious)
  - Threshold-based decisions (optimal information economics)

  This is why collaboration works: **compatible cognitive architectures**.
  """

  alias Statecraft.Grammar.{SemanticSignature, Attention}
  alias StatecraftNative

  defstruct [
    :reconstruction,
    :confidence,
    :worthiness,
    :should_consume,
    :derivatives_used,
    :threshold,
    :metadata
  ]

  @type derivative :: %{
          content: String.t(),
          semantic_vector: list(float()),
          quality: float(),
          metadata: map()
        }

  @type reconstruction_result :: %__MODULE__{
          reconstruction: list(float()),
          confidence: float(),
          worthiness: float(),
          should_consume: boolean(),
          derivatives_used: integer(),
          threshold: float(),
          metadata: map()
        }

  @doc """
  Reconstruct source from derivatives using Bayesian integration.

  ## Parameters

  - `derivatives` - List of derivative artifacts (comments, reviews, etc.)
  - `opts` - Options:
    - `:threshold` - Decision threshold (default: 0.70, Loc's empirical value)
    - `:max_derivatives` - Maximum to consume (default: 20)
    - `:time_per_derivative` - Minutes per derivative (default: 5.0)
    - `:prior` - Prior belief (default: uniform)

  ## Returns

  `%SemanticReconstructor{}` with:
  - `reconstruction` - Final mental model (semantic vector)
  - `confidence` - Confidence in reconstruction (0.0-1.0)
  - `worthiness` - P(source worth consuming) (0.0-1.0)
  - `should_consume` - Decision: worthiness > threshold?
  - `derivatives_used` - Number consumed before optimal stopping

  ## Example

      derivatives = [
        %{content: "Wikipedia summary", semantic_vector: [...], quality: 0.85, metadata: %{}},
        %{content: "Reddit comment", semantic_vector: [...], quality: 0.75, metadata: %{}},
        %{content: "Review", semantic_vector: [...], quality: 0.80, metadata: %{}}
      ]

      result = SemanticReconstructor.reconstruct(derivatives)
      # => %SemanticReconstructor{
      #      worthiness: 0.68,
      #      should_consume: false,  # < 0.70 threshold
      #      confidence: 0.82,
      #      derivatives_used: 5
      #    }
  """
  def reconstruct(derivatives, opts \\ []) do
    threshold = Keyword.get(opts, :threshold, 0.70)
    max_derivatives = Keyword.get(opts, :max_derivatives, 20)
    prior = Keyword.get(opts, :prior, nil)

    # Sort by quality (best first)
    derivatives =
      derivatives
      |> Enum.sort_by(fn d -> d.quality end, :desc)
      |> Enum.take(max_derivatives)

    # Initialize reconstruction
    reconstruction = prior || uniform_prior(derivatives)

    # Iteratively consume derivatives
    {final_reconstruction, n_used, confidence} =
      derivatives
      |> Enum.reduce_while({reconstruction, 0, 0.0}, fn derivative, {recon, n, _conf} ->
        # Bayesian update (using native Rust for speed)
        updated_recon = bayesian_update(recon, derivative.semantic_vector, derivative.quality)

        # Update confidence
        new_confidence = compute_confidence(updated_recon, n + 1)

        # Check optimal stopping
        if should_stop?(n + 1, derivatives, new_confidence) do
          {:halt, {updated_recon, n + 1, new_confidence}}
        else
          {:cont, {updated_recon, n + 1, new_confidence}}
        end
      end)

    # Calculate worthiness P(source worth consuming | reconstruction)
    worthiness =
      calculate_worthiness(final_reconstruction, Enum.take(derivatives, n_used), confidence)

    # Make decision
    should_consume = worthiness > threshold

    %__MODULE__{
      reconstruction: final_reconstruction,
      confidence: confidence,
      worthiness: worthiness,
      should_consume: should_consume,
      derivatives_used: n_used,
      threshold: threshold,
      metadata: %{
        total_available: length(derivatives),
        stopped_early: n_used < length(derivatives)
      }
    }
  end

  @doc """
  Streaming reconstruction: update as derivatives arrive.

  Useful for real-time interfaces (Orbital Room derivative feed).
  """
  def stream_update(current_state, new_derivative) do
    # Incremental Bayesian update
    updated_recon =
      bayesian_update(
        current_state.reconstruction,
        new_derivative.semantic_vector,
        new_derivative.quality
      )

    n_used = current_state.derivatives_used + 1
    confidence = compute_confidence(updated_recon, n_used)

    %{
      current_state
      | reconstruction: updated_recon,
        derivatives_used: n_used,
        confidence: confidence
    }
  end

  # Private implementation

  defp uniform_prior(derivatives) do
    # Uniform prior = maximum ignorance
    # Use dimensionality of first derivative
    case derivatives do
      [first | _] ->
        dim = length(first.semantic_vector)
        List.duplicate(1.0 / dim, dim)

      [] ->
        []
    end
  end

  defp bayesian_update(posterior, likelihood, quality) do
    # P(S | D) ∝ P(D | S) · P(S)
    # Likelihood weighted by derivative quality

    # Use native Rust for fast vector operations
    weighted_likelihood =
      Enum.map(likelihood, fn l -> :math.pow(l, quality) end)

    # Element-wise multiplication
    new_posterior =
      Enum.zip(posterior, weighted_likelihood)
      |> Enum.map(fn {p, l} -> p * l end)

    # Normalize
    sum = Enum.sum(new_posterior)

    if sum > 0 do
      Enum.map(new_posterior, fn p -> p / sum end)
    else
      posterior
    end
  end

  defp compute_confidence(reconstruction, n_derivatives) do
    # Confidence based on:
    # 1. Entropy (lower = more concentrated = higher confidence)
    # 2. Sample size (more derivatives = higher confidence)

    # Entropy confidence
    entropy = calculate_entropy(reconstruction)
    max_entropy = :math.log2(length(reconstruction))
    entropy_confidence = 1.0 - entropy / max_entropy

    # Sample size confidence (asymptotic to 1)
    sample_confidence = 1.0 - :math.exp(-n_derivatives / 5.0)

    # Combined (60% entropy, 40% sample size)
    0.6 * entropy_confidence + 0.4 * sample_confidence
  end

  defp calculate_entropy(distribution) do
    # H(X) = -Σ p(x) log₂ p(x)
    distribution
    |> Enum.map(fn p ->
      if p > 0 do
        -p * :math.log2(p)
      else
        0.0
      end
    end)
    |> Enum.sum()
  end

  defp should_stop?(n, derivatives, confidence) do
    cond do
      # Always consume at least 3 derivatives (minimum sample)
      n < 3 ->
        false

      # High confidence + reasonable sample
      confidence > 0.85 and n >= 5 ->
        true

      # Reached max
      n >= length(derivatives) ->
        true

      # Marginal benefit < marginal cost
      # (Simplified: if next derivative is significantly lower quality, stop)
      n < length(derivatives) ->
        next_derivative = Enum.at(derivatives, n)

        current_avg_quality =
          derivatives |> Enum.take(n) |> Enum.map(& &1.quality) |> Enum.sum() |> Kernel./(n)

        marginal_info = next_derivative.quality * (1 - current_avg_quality)
        # Heuristic: ~0.5 info units per 5 min
        marginal_cost = 0.5

        marginal_info < marginal_cost

      true ->
        false
    end
  end

  defp calculate_worthiness(reconstruction, derivatives, confidence) do
    # P(source worth consuming | reconstruction, confidence)
    #
    # Factors:
    # 1. Consensus (high agreement = maybe not worth it)
    # 2. Debate (high disagreement = interesting, worth it)
    # 3. Novelty (high information content = worth experiencing)
    # 4. Confidence gap (low confidence = need source)

    # Consensus: variance of derivatives (low variance = high consensus)
    variance = calculate_derivative_variance(derivatives)
    consensus = 1.0 - min(variance, 1.0)

    # Debate: same variance (high = interesting disagreement)
    debate = min(variance, 1.0)

    # Novelty: entropy of reconstruction
    novelty = calculate_entropy(reconstruction) / :math.log2(length(reconstruction))

    # Confidence gap
    confidence_gap = 1.0 - confidence

    # Weighted combination (from paper)
    worthiness =
      0.2 * consensus +
        0.3 * debate +
        0.3 * novelty +
        0.2 * confidence_gap

    max(0.0, min(1.0, worthiness))
  end

  defp calculate_derivative_variance(derivatives) do
    if length(derivatives) < 2 do
      0.0
    else
      # Calculate pairwise distances
      pairs =
        for i <- 0..(length(derivatives) - 1),
            j <- (i + 1)..(length(derivatives) - 1) do
          d_i = Enum.at(derivatives, i)
          d_j = Enum.at(derivatives, j)

          # Use native Rust for fast similarity
          1.0 - StatecraftNative.vector_similarity(d_i.semantic_vector, d_j.semantic_vector)
        end

      if length(pairs) > 0 do
        Enum.sum(pairs) / length(pairs)
      else
        0.0
      end
    end
  end

  @doc """
  Create derivative from content string.

  Generates semantic vector representation.
  """
  def create_derivative(content, quality, metadata \\ %{}) do
    # Generate semantic signature
    signature = SemanticSignature.generate(content, metadata[:source] || "unknown", metadata)

    %{
      content: content,
      semantic_vector: signature.core_pattern,
      quality: quality,
      metadata: metadata
    }
  end

  @doc """
  Assess derivative quality from metadata.

  Uses heuristics when ground truth unavailable.
  """
  def assess_quality(metadata) do
    base = 0.5

    quality = base

    # Upvotes/engagement
    quality = if metadata[:upvotes] && metadata[:upvotes] > 100, do: quality + 0.1, else: quality

    # Author reputation
    quality =
      if metadata[:author_karma] && metadata[:author_karma] > 10000,
        do: quality + 0.1,
        else: quality

    # Awards/recognition
    quality = if metadata[:awards] && metadata[:awards] > 0, do: quality + 0.1, else: quality

    # Depth (length as proxy for thoroughness)
    quality = if metadata[:length] && metadata[:length] > 500, do: quality + 0.1, else: quality

    # Discussion (sparked conversation)
    quality = if metadata[:replies] && metadata[:replies] > 10, do: quality + 0.1, else: quality

    min(1.0, quality)
  end
end
