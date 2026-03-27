defmodule Statecraft.Grammar.IFG do
  @moduledoc """
  Information Flow Grammar - Backwards provenance tracking across substrate transformations.

  Tracks:
  - Information packets (semantic signature + attention weight)
  - Entities (humans, AIs, organizations)
  - Flows between entities
  - Provenance paths (backwards tracing)

  Based on LMG+IFG Framework Documentation.
  """

  alias Statecraft.Grammar.{Attention, LMG, SemanticSignature}

  @type information_packet :: %{
          id: String.t(),
          signature: SemanticSignature.signature(),
          content: String.t(),
          attention_weight: Attention.attention_weight(),
          metadata: map()
        }

  @type information_entity :: %{
          id: String.t(),
          type: LMG.entity_type(),
          attention_profile: Attention.attention_profile(),
          lmg_entity: LMG.entity(),
          connections: list(connection()),
          signature_history: %{
            encountered: list(SemanticSignature.signature()),
            generated: list(SemanticSignature.signature())
          }
        }

  @type connection :: %{
          target_id: String.t(),
          type: connection_type(),
          strength: float()
        }

  @type connection_type ::
          :direct
          | :observed
          | :inferred
          | :artifact_peeking

  @type information_flow :: %{
          id: String.t(),
          packet: information_packet(),
          source_id: String.t(),
          target_id: String.t(),
          timestamp: DateTime.t(),
          transformation: atom() | nil,
          attention_captured: boolean(),
          hijack_detected: Attention.hijack_pattern() | nil
        }

  @type provenance_path :: %{
          source_id: String.t(),
          target_id: String.t(),
          hops: list(information_flow()),
          confidence: float(),
          transformations: list(atom())
        }

  @doc """
  Track information flow from source to target.

  This is the critical integration point where attention meets provenance.

  Returns complete flow record with:
  - Attention weight computed for target
  - Hijacking detection
  - Signature tracking
  """
  def track_flow(packet, source, target, transformation \\ nil) do
    # Compute attention weight for target entity
    weight =
      Attention.compute_weight(
        target.attention_profile,
        packet.content,
        packet.metadata
      )

    # Detect hijacking attempts
    {hijack_status, hijack_pattern} = Attention.detect_hijacking(weight, target.attention_profile)

    # Check if attention was captured (score above threshold)
    attention_score = Attention.calculate_score(weight)
    captured = attention_score > 0.6

    # Apply transformation to signature if needed
    transformed_signature =
      if transformation do
        SemanticSignature.mutate(packet.signature, transformation)
      else
        packet.signature
      end

    # Record attention event
    updated_profile =
      Attention.record_event(
        target.attention_profile,
        source.id,
        weight,
        captured,
        hijack_pattern
      )

    # Create flow record
    flow = %{
      id: generate_flow_id(),
      packet: %{packet | signature: transformed_signature, attention_weight: weight},
      source_id: source.id,
      target_id: target.id,
      timestamp: DateTime.utc_now(),
      transformation: transformation,
      attention_captured: captured,
      hijack_detected: hijack_pattern
    }

    # Update target entity
    updated_target =
      if captured do
        %{
          target
          | attention_profile: updated_profile,
            signature_history: %{
              target.signature_history
              | encountered: [transformed_signature | target.signature_history.encountered]
            }
        }
      else
        %{target | attention_profile: updated_profile}
      end

    {:ok, flow, updated_target, hijack_status}
  end

  @doc """
  Trace provenance backwards from an observed behavior to find information source.

  Given:
  - Entity showing behavior change
  - Observed behavior delta

  Trace backwards to find:
  - Information source
  - Transmission path
  - Transformations along the way
  - Confidence score
  """
  def trace_provenance(target_entity, behavior_signature, entities, flows, max_depth \\ 5) do
    # Find matching signatures in library (all entities' generated signatures)
    all_signatures =
      Enum.flat_map(entities, fn entity ->
        Enum.map(entity.signature_history.generated, fn sig ->
          {entity.id, sig}
        end)
      end)

    # Find similar signatures
    candidates =
      all_signatures
      |> Enum.map(fn {entity_id, sig} ->
        similarity = SemanticSignature.similarity(behavior_signature, sig)
        {entity_id, sig, similarity}
      end)
      |> Enum.filter(fn {_id, _sig, sim} -> sim >= 0.6 end)
      |> Enum.sort_by(fn {_id, _sig, sim} -> sim end, :desc)

    # For each candidate, construct possible paths
    paths =
      Enum.flat_map(candidates, fn {source_id, source_sig, sim} ->
        construct_paths(source_id, target_entity.id, flows, max_depth)
        |> Enum.map(fn path ->
          score_path(path, source_sig, behavior_signature, sim)
        end)
      end)
      |> Enum.sort_by(fn path -> path.confidence end, :desc)
      |> Enum.take(10)

    {:ok, paths}
  end

  @doc """
  Create an information packet from content.
  """
  def create_packet(content, source_id, metadata \\ %{}) do
    signature = SemanticSignature.generate(content, source_id, metadata)

    %{
      id: generate_packet_id(),
      signature: signature,
      content: content,
      attention_weight: nil,
      # Will be computed per-target
      metadata: metadata
    }
  end

  @doc """
  Create an information entity from basic data.
  """
  def create_entity(id, type) do
    %{
      id: id,
      type: type,
      attention_profile: Attention.default_profile(id, type),
      lmg_entity: %{
        id: id,
        type: type,
        position: LMG.default_position(type),
        trajectory: [],
        attention_tactics: []
      },
      connections: [],
      signature_history: %{
        encountered: [],
        generated: []
      }
    }
  end

  @doc """
  Add connection between two entities.
  """
  def add_connection(entity, target_id, connection_type, strength \\ 1.0) do
    connection = %{
      target_id: target_id,
      type: connection_type,
      strength: strength
    }

    %{entity | connections: [connection | entity.connections]}
  end

  @doc """
  Record that an entity generated a signature.
  """
  def record_generated_signature(entity, signature) do
    %{
      entity
      | signature_history: %{
          entity.signature_history
          | generated: [signature | entity.signature_history.generated]
        }
    }
  end

  # Private helpers

  defp generate_flow_id do
    "flow_#{:crypto.strong_rand_bytes(8) |> Base.encode16(case: :lower)}"
  end

  defp generate_packet_id do
    "packet_#{:crypto.strong_rand_bytes(8) |> Base.encode16(case: :lower)}"
  end

  defp construct_paths(
         source_id,
         target_id,
         flows,
         max_depth,
         current_path \\ [],
         visited \\ MapSet.new()
       ) do
    if length(current_path) >= max_depth or MapSet.member?(visited, source_id) do
      []
    else
      if source_id == target_id do
        [Enum.reverse(current_path)]
      else
        # Find all flows from source_id
        outgoing =
          Enum.filter(flows, fn flow ->
            flow.source_id == source_id and not MapSet.member?(visited, flow.target_id)
          end)

        # Recurse on each
        Enum.flat_map(outgoing, fn flow ->
          construct_paths(
            flow.target_id,
            target_id,
            flows,
            max_depth,
            [flow | current_path],
            MapSet.put(visited, source_id)
          )
        end)
      end
    end
  end

  defp score_path(hops, _source_sig, _target_sig, signature_similarity) do
    # Score based on:
    # - Signature similarity (40%)
    # - Path quality/strength (30%)
    # - Transformation fidelity (20%)
    # - Length penalty (10%)

    path_quality =
      if length(hops) == 0 do
        0.0
      else
        Enum.map(hops, fn flow ->
          if flow.attention_captured, do: 1.0, else: 0.3
        end)
        |> Enum.sum()
        |> Kernel./(length(hops))
      end

    transformation_fidelity =
      if length(hops) == 0 do
        1.0
      else
        # Fewer transformations = higher fidelity
        transformations = Enum.count(hops, fn flow -> flow.transformation != nil end)
        max(0.3, 1.0 - transformations * 0.15)
      end

    length_penalty = max(0.3, 1.0 - length(hops) * 0.1)

    confidence =
      signature_similarity * 0.40 +
        path_quality * 0.30 +
        transformation_fidelity * 0.20 +
        length_penalty * 0.10

    transformations =
      Enum.map(hops, fn flow -> flow.transformation end)
      |> Enum.filter(fn t -> t != nil end)

    %{
      source_id: if(length(hops) > 0, do: hd(hops).source_id, else: nil),
      target_id: if(length(hops) > 0, do: List.last(hops).target_id, else: nil),
      hops: hops,
      confidence: confidence,
      transformations: transformations
    }
  end
end
