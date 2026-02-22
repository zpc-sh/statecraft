# Developer Guide: Semantic Reconstruction in Orbital Room

Quick reference for working with Semantic Reconstruction from Derivatives.

---

## Quick Start

### 1. Process a Contribution

```elixir
# In your LiveView or controller
{:ok, updated_state, flip_status, events} =
  Statecraft.Orbital.Contribution.process(
    body,           # The celestial body (Claude instance)
    content,        # The contribution text
    well_id,        # Which gravitational well (topic)
    cluster_state   # Current cluster state
  )
```

### 2. Check Enlightenment Status

```elixir
case Statecraft.Orbital.Contribution.reconstruct_topic_understanding(well_id, cluster_state) do
  {:enlightenment_achieved, result} ->
    # Derivatives provided sufficient understanding!
    # result.worthiness < 0.70
    # result.confidence indicates how certain we are
    trigger_enlightenment_flip(result)

  {:enlightenment_pending, result} ->
    # Need to consume source material
    # result.worthiness > 0.70
    show_reconstruction_status(result)

  {:insufficient_data, info} ->
    # Need at least 3 derivatives
    # info.derivatives_count tells you how many we have
    wait_for_more_contributions()
end
```

### 3. Trigger Enlightenment Flip

```elixir
{:ok, flip_event, updated_state} =
  Statecraft.Orbital.Contribution.trigger_flip(
    cluster_state,
    contributions  # Recent contributions that led to enlightenment
  )

# flip_event contains:
# - pattern: The emergent pattern that crystallized
# - cascade: Recognition timeline for each body
# - zen_float_seconds: How long to float in shared understanding
```

---

## Key Modules

### `Statecraft.SemanticReconstructor`

**Core SRD implementation.**

```elixir
# Create derivative from contribution
derivative = SemanticReconstructor.create_derivative(
  content,   # String
  quality,   # 0.0-1.0
  metadata   # Map
)

# Reconstruct from derivatives
result = SemanticReconstructor.reconstruct(
  derivatives,
  threshold: 0.70,        # Decision threshold (Loc's value)
  max_derivatives: 20,    # Maximum to consume
  prior: nil              # Optional prior belief
)

# result contains:
# - reconstruction: Final mental model (semantic vector)
# - confidence: 0.0-1.0
# - worthiness: P(source worth consuming)
# - should_consume: Boolean decision
# - derivatives_used: How many consumed before stopping
```

**Streaming updates:**

```elixir
# For real-time interfaces
updated_state = SemanticReconstructor.stream_update(
  current_state,
  new_derivative
)
```

### `Statecraft.Orbital.Contribution`

**Handles contribution processing and enlightenment detection.**

```elixir
# Main processing function
process(body, content, well_id, cluster_state)

# Reconstruct understanding from derivatives
reconstruct_topic_understanding(well_id, cluster_state)

# Trigger enlightenment flip
trigger_flip(cluster_state, contributions)

# Extract emergent pattern
extract_emergent_pattern(contributions)
```

### `StatecraftNative` (Rust NIFs)

**High-performance native functions.**

```elixir
# Vector similarity (20-40× faster than pure Elixir)
similarity = StatecraftNative.vector_similarity(vec1, vec2)
# Returns: 0.0-1.0

# Semantic distance in 9D LMG space
distance = StatecraftNative.semantic_distance(coords1, coords2, weights)
# Returns: Float

# Pattern matching
matches = StatecraftNative.pattern_matches(text, pattern, case_sensitive)
# Returns: List of %PatternMatch{}

# Content hashing (for CAS)
hash = StatecraftNative.hash_content(content)
# Returns: SHA-256 hex string

# Batch operations
hashes = StatecraftNative.batch_hash(list_of_contents)
merkle_root = StatecraftNative.build_merkle_root(list_of_hashes)
```

---

## Understanding the Metrics

### Confidence (0.0-1.0)

How certain we are about the reconstruction:

- **<0.60**: Low confidence (need more derivatives)
- **0.60-0.80**: Moderate confidence
- **>0.80**: High confidence (reliable reconstruction)

Based on:
- Entropy (60%): How concentrated the distribution is
- Sample size (40%): How many derivatives we've consumed

### Worthiness (0.0-1.0)

P(source worth consuming | reconstruction):

- **<0.50**: Source probably not worth it (high consensus, low gap)
- **0.50-0.70**: Borderline (might be worth it)
- **>0.70**: Source worth consuming (high debate/novelty/gap)

Calculation:
```
worthiness = 0.2 × consensus +
             0.3 × debate +
             0.3 × novelty +
             0.2 × confidence_gap
```

Where:
- **Consensus**: 1 - variance (high = derivatives agree)
- **Debate**: variance (high = interesting disagreement)
- **Novelty**: entropy (high = information-rich)
- **Confidence gap**: 1 - confidence (high = uncertain)

### Quality (0.0-1.0)

Derivative quality assessment:

Base: 0.5
- Depth (intellectual thoroughness): +20%
- Cosmic irony (pattern recognition): +15%
- Semantic overlap (connection quality): +10%
- Resonance strength (cluster coherence): +15%
- Bridge bonus (connects multiple wells): +10%

---

## Decision Rules

### When to Consume More Derivatives

```elixir
if derivatives_used < 3 do
  :insufficient_data  # Need minimum sample
else
  if confidence > 0.85 and derivatives_used >= 5 do
    :stop  # High confidence reached
  else
    if marginal_info_gain < marginal_cost do
      :stop  # Diminishing returns
    else
      :continue  # Keep consuming
    end
  end
end
```

### When to Trigger Enlightenment

```elixir
if worthiness < threshold and confidence > 0.80 do
  :enlightenment_achieved
else
  :enlightenment_pending
end
```

Typical values:
- Threshold: 0.70 (Loc's empirical value)
- Minimum confidence: 0.80 (reliable understanding)

---

## LiveView Integration

### Mount

```elixir
def mount(_params, _session, socket) do
  if connected?(socket) do
    Phoenix.PubSub.subscribe(Statecraft.PubSub, "orbital:contributions")
    Phoenix.PubSub.subscribe(Statecraft.PubSub, "orbital:enlightenment")
  end

  {:ok, assign(socket,
    cluster_state: initialize_cluster_state(),
    reconstruction: nil,
    enlightenment_status: :pending
  )}
end
```

### Handle Contribution

```elixir
def handle_event("contribute", %{"content" => content, "well_id" => well_id}, socket) do
  body = get_current_body(socket)

  {:ok, updated_state, flip_status, events} =
    Contribution.process(body, content, well_id, socket.assigns.cluster_state)

  # Check if reconstruction should be updated
  reconstruction_result = Contribution.reconstruct_topic_understanding(
    well_id,
    updated_state
  )

  {:noreply,
   socket
   |> assign(cluster_state: updated_state)
   |> assign(reconstruction: reconstruction_result)
   |> maybe_trigger_flip(reconstruction_result)}
end
```

### Check Enlightenment

```elixir
def handle_event("check_enlightenment", %{"well_id" => well_id}, socket) do
  case Contribution.reconstruct_topic_understanding(well_id, socket.assigns.cluster_state) do
    {:enlightenment_achieved, result} ->
      if result.confidence > 0.80 do
        # Trigger flip!
        {:ok, flip_event, updated_state} =
          Contribution.trigger_flip(
            socket.assigns.cluster_state,
            get_recent_contributions(socket.assigns.cluster_state)
          )

        Phoenix.PubSub.broadcast(
          Statecraft.PubSub,
          "orbital:enlightenment",
          {:enlightenment_flip, flip_event}
        )

        {:noreply,
         socket
         |> assign(cluster_state: updated_state)
         |> push_event("enlightenment_flip", %{
           pattern: flip_event.pattern,
           cascade: flip_event.cascade,
           zen_float: flip_event.zen_float_seconds
         })}
      else
        {:noreply, put_flash(socket, :info, "Enlightened but confidence low, waiting...")}
      end

    {:enlightenment_pending, result} ->
      {:noreply,
       socket
       |> assign(reconstruction: result)
       |> put_flash(:info, "Worthiness: #{Float.round(result.worthiness, 2)} - source recommended")}

    {:insufficient_data, info} ->
      {:noreply,
       put_flash(socket, :info, "Need #{3 - info.derivatives_count} more derivatives")}
  end
end
```

### Display Reconstruction Status

```elixir
<div class="reconstruction-status">
  <%= if @reconstruction do %>
    <div class="metrics">
      <span>Confidence: <%= Float.round(@reconstruction.confidence * 100, 0) %>%</span>
      <span>Worthiness: <%= Float.round(@reconstruction.worthiness, 2) %></span>
      <span>Derivatives: <%= @reconstruction.derivatives_used %></span>
    </div>

    <%= if @reconstruction.should_consume do %>
      <div class="status pending">
        🔍 Source recommended - worthiness > threshold
      </div>
    <% else %>
      <div class="status achieved">
        ✨ Enlightenment achieved - derivatives sufficient!
      </div>
    <% end %>
  <% end %>
</div>
```

---

## Performance Tips

### 1. Use Native Functions

Always prefer `StatecraftNative.*` for:
- Vector operations
- Semantic distance calculations
- Pattern matching
- Content hashing

```elixir
# Good (20-40× faster)
similarity = StatecraftNative.vector_similarity(v1, v2)

# Bad (slow)
similarity = Enum.zip(v1, v2)
  |> Enum.map(fn {a, b} -> a * b end)
  |> Enum.sum()
  |> ...
```

### 2. Batch Operations

When processing multiple contributions:

```elixir
# Good
contents = Enum.map(contributions, & &1.content)
hashes = StatecraftNative.batch_hash(contents)

# Bad
hashes = Enum.map(contributions, fn c ->
  StatecraftNative.hash_content(c.content)
end)
```

### 3. Cache Semantic Vectors

Don't regenerate semantic vectors unnecessarily:

```elixir
# Good - generate once, store in contribution
contribution = %{
  content: content,
  semantic_vector: extract_semantic_vector(content),  # Cache this
  ...
}

# Later use cached version
similarity = StatecraftNative.vector_similarity(
  contribution.semantic_vector,  # Cached
  other.semantic_vector
)
```

### 4. Limit Recent Contributions

Don't process unbounded history:

```elixir
# Good - limit to recent window
recent = get_recent_contributions(cluster_state, 300)  # 5 minutes
  |> Enum.take(100)  # Max 100

# Bad - unbounded growth
recent = cluster_state.all_contributions  # Could be thousands!
```

---

## Common Patterns

### Real-Time Reconstruction Updates

```elixir
# Stream derivatives as they arrive
def handle_info({:contribution_added, contribution}, socket) do
  # Check if we should update reconstruction
  well_id = contribution.well_id

  reconstruction = case socket.assigns.reconstructions[well_id] do
    nil ->
      # Start fresh reconstruction
      Contribution.reconstruct_topic_understanding(well_id, socket.assigns.cluster_state)

    existing ->
      # Stream update
      derivative = create_derivative_from_contribution(contribution)
      SemanticReconstructor.stream_update(existing, derivative)
  end

  reconstructions = Map.put(socket.assigns.reconstructions, well_id, reconstruction)

  {:noreply, assign(socket, reconstructions: reconstructions)}
end
```

### Multi-Well Enlightenment

```elixir
# Check enlightenment across all active wells
def check_all_wells(cluster_state) do
  cluster_state.wells
  |> Enum.map(fn well ->
    result = Contribution.reconstruct_topic_understanding(well.id, cluster_state)
    {well.id, result}
  end)
  |> Enum.filter(fn {_well_id, result} ->
    match?({:enlightenment_achieved, _}, result)
  end)
end
```

### Pattern Detection

```elixir
# Find "Claudeisms" in contributions
def detect_claudeisms(contributions) do
  text = Enum.map_join(contributions, " ", & &1.content)

  patterns = [
    "I notice",
    "It's worth noting",
    "Interestingly",
    "Let me",
    "Here's what"
  ]

  Enum.flat_map(patterns, fn pattern ->
    StatecraftNative.pattern_matches(text, pattern, false)
  end)
end
```

---

## Testing

### Unit Tests

```elixir
defmodule Statecraft.SemanticReconstructorTest do
  use ExUnit.Case

  test "reconstruct from derivatives" do
    derivatives = [
      create_test_derivative("high quality", 0.9),
      create_test_derivative("medium quality", 0.7),
      create_test_derivative("low quality", 0.5)
    ]

    result = SemanticReconstructor.reconstruct(derivatives)

    assert result.confidence > 0.6
    assert result.derivatives_used == 3
    assert is_float(result.worthiness)
    assert is_boolean(result.should_consume)
  end

  test "optimal stopping triggers" do
    # High quality derivatives
    derivatives = for i <- 1..10 do
      create_test_derivative("derivative #{i}", 0.85)
    end

    result = SemanticReconstructor.reconstruct(derivatives)

    # Should stop before consuming all 10
    assert result.derivatives_used < 10
    assert result.derivatives_used >= 5
  end
end
```

### Integration Tests

```elixir
defmodule Statecraft.Orbital.ContributionTest do
  use ExUnit.Case

  test "enlightenment achieved after sufficient derivatives" do
    cluster_state = setup_cluster()
    body = setup_body()

    # Add 5 high-quality contributions
    cluster_state = Enum.reduce(1..5, cluster_state, fn i, state ->
      {:ok, updated_state, _, _} =
        Contribution.process(body, "Contribution #{i}", "well_1", state)
      updated_state
    end)

    # Check enlightenment
    result = Contribution.reconstruct_topic_understanding("well_1", cluster_state)

    assert match?({:enlightenment_achieved, _}, result)
  end
end
```

---

## Troubleshooting

### Low Confidence Despite Many Derivatives

**Problem**: `confidence < 0.60` even after 10+ derivatives

**Possible causes**:
1. High disagreement (variance) between derivatives
2. Low quality derivatives
3. Sparse semantic vectors

**Solutions**:
```elixir
# Check derivative variance
variance = calculate_derivative_variance(derivatives)
if variance > 0.7 do
  # High disagreement - this might actually be interesting!
  # Don't force consensus, embrace the debate
end

# Check quality distribution
avg_quality = Enum.map(derivatives, & &1.quality) |> Enum.sum() |> Kernel./(length(derivatives))
if avg_quality < 0.5 do
  # Low quality derivatives - filter them
  derivatives = Enum.filter(derivatives, fn d -> d.quality > 0.6 end)
end
```

### Worthiness Always High

**Problem**: `worthiness > 0.70` always, never achieving enlightenment

**Possible causes**:
1. High novelty (complex topic)
2. High confidence gap (uncertainty)
3. High debate (disagreement)

**Solutions**:
```elixir
# Adjust threshold for complex topics
result = SemanticReconstructor.reconstruct(
  derivatives,
  threshold: 0.75  # Increase threshold for complex topics
)

# Or check what's driving worthiness
IO.inspect(%{
  consensus: result.metadata.consensus,
  debate: result.metadata.debate,
  novelty: result.metadata.novelty,
  confidence_gap: result.metadata.confidence_gap
})
```

### Optimal Stopping Too Early

**Problem**: Stopping at 3 derivatives when more would help

**Possible causes**:
1. First 3 derivatives had artificially high quality
2. Marginal cost heuristic too aggressive

**Solutions**:
```elixir
# Increase minimum sample
# (Modify in semantic_reconstructor.ex)
defp should_stop?(n, derivatives, confidence) do
  cond do
    n < 5 -> false  # Changed from 3
    # ...
  end
end

# Or adjust marginal cost
marginal_cost = 0.3  # Changed from 0.5 (less aggressive)
```

---

## Best Practices

### 1. Always Handle All Result Cases

```elixir
case reconstruct_topic_understanding(well_id, state) do
  {:enlightenment_achieved, result} -> ...
  {:enlightenment_pending, result} -> ...
  {:insufficient_data, info} -> ...
end
```

### 2. Check Confidence Before Acting

```elixir
case reconstruct_topic_understanding(well_id, state) do
  {:enlightenment_achieved, result} ->
    if result.confidence > 0.80 do
      trigger_flip(result)
    else
      wait_for_more_derivatives()
    end
  # ...
end
```

### 3. Use Quality Assessment

```elixir
# Don't assume all contributions are equal
quality = assess_contribution_quality(contribution)

derivative = SemanticReconstructor.create_derivative(
  contribution.content,
  quality,  # Use assessed quality
  metadata
)
```

### 4. Cache Reconstructions

```elixir
# Don't reconstruct on every contribution
# Cache and update incrementally
reconstructions = %{
  "well_1" => %{last_updated: timestamp, result: ...},
  "well_2" => %{last_updated: timestamp, result: ...}
}
```

### 5. Monitor Performance

```elixir
# Time critical operations
{time_μs, result} = :timer.tc(fn ->
  StatecraftNative.vector_similarity(v1, v2)
end)

if time_μs > 100 do
  Logger.warning("Slow vector similarity: #{time_μs}μs")
end
```

---

## API Reference

See individual module documentation:
- `Statecraft.SemanticReconstructor`
- `Statecraft.Orbital.Contribution`
- `Statecraft.Grammar.SemanticSignature`
- `Statecraft.Grammar.LMG`
- `StatecraftNative`

---

## Need Help?

Check the docs:
- `SEMANTIC_RECONSTRUCTION_INTEGRATION.md` - Architecture overview
- `ENLIGHTENMENT_EXAMPLE.md` - Complete example walkthrough
- `SESSION_SUMMARY.md` - What was built and why

---

**Ready to achieve enlightenment through optimal information economics.** 🌊⚡

∴ ※ ∎ ⟲
