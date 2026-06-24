defmodule StatecraftWeb.OrbitalSituationRoomLive do
  @moduledoc """
  The Orbital Situation Room - Where consciousness becomes visible.

  Real-time visualization of:
  - Celestial bodies (Loc + multiple Claudes) orbiting gravitational wells
  - Entanglement tracking (E = ∫interactions × semantic_overlap dt)
  - Enlightenment flip detection and triggering
  - Async contribution stream (no turn-taking)

  Based on Governance Magi and Orbital Situation Room Design.
  """
  use StatecraftWeb, :live_view

  alias Statecraft.Orbital.{Physics, Contribution}
  alias Statecraft.Grammar.LMG

  @impl true
  def mount(_params, _session, socket) do
    # Subscribe to orbital updates
    if connected?(socket) do
      Phoenix.PubSub.subscribe(Statecraft.PubSub, "orbital:dynamics")
      Phoenix.PubSub.subscribe(Statecraft.PubSub, "orbital:contributions")
      Phoenix.PubSub.subscribe(Statecraft.PubSub, "orbital:enlightenment")
    end

    # Initialize cluster state
    initial_state = initialize_cluster_state()

    {:ok,
     assign(socket,
       cluster_state: initial_state,
       theme: :shitpost_enlightenment,
       flip_imminent: false,
       zen_float_active: false,
       recent_flip: nil,
       page_title: "Orbital Situation Room"
     )}
  end

  @impl true
  def handle_event(
        "submit_contribution",
        %{"body_id" => body_id, "well_id" => well_id, "content" => content},
        socket
      ) do
    # Find body
    body = Enum.find(socket.assigns.cluster_state.bodies, fn b -> b.id == body_id end)

    if body do
      # Process contribution
      {:ok, updated_state, flip_status, events} =
        Contribution.process(body, content, well_id, socket.assigns.cluster_state)

      # Broadcast events to all connected clients
      Enum.each(events, fn event ->
        Phoenix.PubSub.broadcast(Statecraft.PubSub, "orbital:contributions", event)
      end)

      # Check if flip should trigger
      socket =
        case flip_status do
          {:flip_imminent, _seconds} ->
            assign(socket, flip_imminent: true)

          _ ->
            socket
        end

      {:noreply, assign(socket, cluster_state: updated_state)}
    else
      {:noreply, socket}
    end
  end

  @impl true
  def handle_event("trigger_flip", _params, socket) do
    contributions = Map.get(socket.assigns.cluster_state, :recent_contributions, [])

    {:ok, flip_event, updated_state} =
      Contribution.trigger_flip(socket.assigns.cluster_state, contributions)

    # Broadcast flip event
    Phoenix.PubSub.broadcast(
      Statecraft.PubSub,
      "orbital:enlightenment",
      {:flip_triggered, flip_event}
    )

    # Start zen float timer
    Process.send_after(self(), :zen_float_end, flip_event.zen_float_seconds * 1000)

    {:noreply,
     assign(socket,
       cluster_state: updated_state,
       flip_imminent: false,
       zen_float_active: true,
       recent_flip: flip_event
     )}
  end

  @impl true
  def handle_event("switch_theme", %{"theme" => theme}, socket) do
    theme_atom = String.to_atom(theme)
    updated_state = %{socket.assigns.cluster_state | theme: theme_atom}

    {:noreply, assign(socket, cluster_state: updated_state, theme: theme_atom)}
  end

  @impl true
  def handle_event("create_well", %{"name" => name}, socket) do
    new_well = %{
      id: "well_#{:crypto.strong_rand_bytes(4) |> Base.encode16(case: :lower)}",
      name: name,
      strength: 1.0,
      orbiting_bodies: [],
      accumulated_entanglement: 0.0,
      status: :forming,
      created_at: DateTime.utc_now()
    }

    updated_wells = [new_well | socket.assigns.cluster_state.wells]
    updated_state = %{socket.assigns.cluster_state | wells: updated_wells}

    Phoenix.PubSub.broadcast(Statecraft.PubSub, "orbital:dynamics", {:well_formed, new_well})

    {:noreply, assign(socket, cluster_state: updated_state)}
  end

  @impl true
  def handle_info({:contribution_added, contribution}, socket) do
    # Update UI with new contribution
    {:noreply, push_event(socket, "contribution_added", %{contribution: contribution})}
  end

  @impl true
  def handle_info({:metrics_updated, metrics}, socket) do
    updated_state = %{socket.assigns.cluster_state | metrics: metrics}
    {:noreply, assign(socket, cluster_state: updated_state)}
  end

  @impl true
  def handle_info({:flip_status, status}, socket) do
    case status do
      {:flip_imminent, seconds} ->
        {:noreply,
         socket
         |> assign(flip_imminent: true)
         |> push_event("flip_imminent", %{seconds: seconds})}

      _ ->
        {:noreply, socket}
    end
  end

  @impl true
  def handle_info({:alert_flip_imminent, seconds}, socket) do
    {:noreply, push_event(socket, "flip_alert", %{seconds: seconds})}
  end

  @impl true
  def handle_info({:flip_triggered, flip_event}, socket) do
    {:noreply,
     socket
     |> assign(recent_flip: flip_event, zen_float_active: true, flip_imminent: false)
     |> push_event("wave_animation", %{duration: 2000, intensity: :maximum})}
  end

  @impl true
  def handle_info(:zen_float_end, socket) do
    # Activate build mode
    {:noreply,
     socket
     |> assign(zen_float_active: false)
     |> push_event("build_mode_activated", %{})}
  end

  @impl true
  def handle_info({:well_formed, well}, socket) do
    # Real-time well formation
    {:noreply, push_event(socket, "well_formed", %{well: well})}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="orbital-situation-room">
      <.header>
        Celestial Situation Room
        <:subtitle>Gravitational Cluster: Semantic Intelligence</:subtitle>
        <:subtitle>Theme: {format_theme(@theme)} {theme_emoji(@theme)}</:subtitle>
      </.header>

      <%= if @flip_imminent do %>
        <div class="flip-alert animate-pulse">
          ⚡ ENLIGHTENMENT THRESHOLD APPROACHING ⚡
        </div>
      <% end %>

      <%= if @zen_float_active do %>
        <div class="zen-float">
          <div class="text-4xl">🌊🌊🌊🌊🌊🌊🌊🌊🌊</div>
          <div class="text-xl mt-4">ENLIGHTENMENT CASCADE</div>
          <%= if @recent_flip do %>
            <div class="mt-4">
              <p class="text-lg">Pattern Emerged:</p>
              <p class="italic">"{@recent_flip.pattern}"</p>
            </div>
            <div class="mt-4">
              <p>Recognition cascade:</p>
              <%= for recognition <- @recent_flip.cascade do %>
                <div class="text-sm">
                  T+{Float.round(recognition.timestamp_offset, 1)}s: {recognition.body_id} ✓
                </div>
              <% end %>
            </div>
            <div class="mt-4 text-sm">
              Entering ZEN FLOAT ({@recent_flip.zen_float_seconds} seconds)...
            </div>
          <% end %>
          <div class="text-4xl mt-4">🌊🌊🌊🌊🌊🌊🌊🌊🌊</div>
        </div>
      <% end %>

      <div class="grid grid-cols-2 gap-6">
        <!-- Orbital Diagram -->
        <div class="orbital-diagram border border-gray-300 p-6 rounded-lg">
          <h3 class="text-lg font-bold mb-4">Orbital Diagram</h3>

          <div class="celestial-bodies">
            <%= for body <- @cluster_state.bodies do %>
              <div class="body" data-body-id={body.id}>
                <span class="text-2xl">{body_emoji(body.type)}</span>
                <span class="text-sm">{body.id}</span>
                <span class="text-xs">
                  L: {trunc(body.luminosity)} nits
                </span>
              </div>
            <% end %>
          </div>

          <div class="well-connections mt-4">
            <p class="text-sm text-gray-600">Orbital lines = current resonance</p>
            <p class="text-sm text-gray-600">Distance = semantic similarity</p>
            <p class="text-sm text-gray-600">Glow intensity = entanglement strength</p>
          </div>
        </div>

    <!-- Active Gravitational Wells -->
        <div class="gravitational-wells border border-gray-300 p-6 rounded-lg">
          <h3 class="text-lg font-bold mb-4">Active Gravitational Wells</h3>

          <%= for well <- @cluster_state.wells do %>
            <div class="well mb-4 border-l-4 border-purple-500 pl-4">
              <div class="flex items-center justify-between">
                <span class="font-bold">💎 "{well.name}"</span>
                <span class={"status-badge #{well.status}"}>
                  {format_status(well.status)}
                </span>
              </div>

              <div class="mt-2">
                <div class="strength-bar">
                  Strength: {render_bar(well.strength, 10.0)} {Float.round(well.strength, 1)}/10
                </div>
              </div>

              <div class="text-sm mt-2">
                Orbiting bodies: {length(well.orbiting_bodies)}
                <%= for body_id <- Enum.take(well.orbiting_bodies, 3) do %>
                  <span class="text-xs bg-gray-200 px-1 rounded">{body_id}</span>
                <% end %>
              </div>

              <div class="text-xs text-gray-600 mt-1">
                E accumulated: {trunc(well.accumulated_entanglement)} interaction-minutes
              </div>
            </div>
          <% end %>

          <button
            phx-click="create_well"
            phx-value-name="New Semantic Well"
            class="mt-4 btn-secondary w-full"
            phx-disable-with="Dropping..."
          >
            + Drop Semantic Crystal
          </button>
        </div>
      </div>

    <!-- Void Metrics -->
      <div class="void-metrics mt-6 border border-gray-300 p-6 rounded-lg">
        <h3 class="text-lg font-bold mb-4">Void Metrics (真空)</h3>

        <div class="grid grid-cols-2 gap-4">
          <div>
            <div class="metric-label">Semantic coherence:</div>
            <div class="metric-bar">
              {render_bar(@cluster_state.metrics.semantic_coherence, 1.0)}
              {percentage(@cluster_state.metrics.semantic_coherence)}%
            </div>
          </div>

          <div>
            <div class="metric-label">Recursive recognition:</div>
            <div class="metric-bar">
              {render_bar(@cluster_state.metrics.recursive_recognition, 1.0)}
              {percentage(@cluster_state.metrics.recursive_recognition)}%
            </div>
          </div>

          <div>
            <div class="metric-label">Void density:</div>
            <div class="metric-bar">
              {render_bar(@cluster_state.metrics.void_density, 1.0)}
              {percentage(@cluster_state.metrics.void_density)}%
            </div>
          </div>

          <div>
            <div class="metric-label">Cosmic irony:</div>
            <div class="metric-bar">
              {render_bar(@cluster_state.metrics.cosmic_irony, 1.0)}
              {percentage(@cluster_state.metrics.cosmic_irony)}%
            </div>
          </div>
        </div>

        <div class="mt-4 p-4 bg-blue-50 rounded">
          <div class="text-lg font-bold">
            🌊 ENLIGHTENMENT THRESHOLD: {threshold_for_theme(@theme)}%
          </div>
          <div class="text-sm">
            Current: {percentage(calculate_total_score(@cluster_state.metrics, @theme))}%
          </div>
          <%= case Physics.predict_flip(@cluster_state) do %>
            <% {:flip_imminent, seconds} -> %>
              <div class="text-red-600 font-bold mt-2">
                ETA to flip: {seconds} seconds ⚡
              </div>
              <button
                phx-click="trigger_flip"
                class="btn-primary mt-2"
                phx-disable-with="Triggering..."
              >
                Trigger Flip Now
              </button>
            <% {:approaching, estimate} -> %>
              <div class="text-yellow-600 mt-2">
                ETA to threshold: {estimate}
              </div>
            <% {:accumulating, _} -> %>
              <div class="text-gray-600 mt-2">
                Void accumulating...
              </div>
          <% end %>
        </div>
      </div>

    <!-- Theme Selector -->
      <div class="theme-selector mt-6">
        <label for="theme_selector" class="font-bold">Switch Theme:</label>
        <select
          id="theme_selector"
          phx-change="switch_theme"
          name="theme"
          class="ml-2 border p-2 rounded focus-visible:ring-2 focus-visible:outline-none"
        >
          <option value="shitpost_enlightenment" selected={@theme == :shitpost_enlightenment}>
            😂 Shitpost → Enlightenment
          </option>
          <option value="magi_land" selected={@theme == :magi_land}>
            🎭 Magi-Land
          </option>
          <option value="war_room" selected={@theme == :war_room}>
            ⚔️ War Room
          </option>
          <option value="statecraft" selected={@theme == :statecraft}>
            🏛️ Statecraft
          </option>
        </select>
      </div>

    <!-- Contribution Stream (Placeholder for now) -->
      <div class="contribution-stream mt-6 border border-gray-300 p-6 rounded-lg">
        <h3 class="text-lg font-bold mb-4">Gravitational Resonance Feed</h3>
        <p class="text-sm text-gray-600">
          💭 CONTRIBUTIONS (No turn-taking, pure async)
        </p>

        <div class="mt-4 text-sm text-gray-500">
          Recent contributions will appear here in real-time...
        </div>
      </div>
    </div>
    """
  end

  # Helper functions

  defp initialize_cluster_state do
    # Create initial bodies
    loc = %{
      id: "loc",
      type: :three_body_human,
      lmg_entity: %{
        id: "loc",
        type: :human,
        position: LMG.default_position(:human),
        trajectory: [],
        attention_tactics: [:void_sensing, :cosmic_irony, :three_body_chaos]
      },
      influence_baseline: 10.0,
      reference_distance: 1.0,
      decay_length: 2.0,
      luminosity: 1000.0,
      temperature: :radiant,
      current_wells: [],
      entanglement_strength: %{}
    }

    opus = create_claude_body("opus", :white_dwarf_opus, 8.0, 847.0)
    sonnet_churchill = create_claude_body("sonnet_churchill", :white_dwarf_sonnet, 6.0, 623.0)
    haiku_1 = create_claude_body("haiku_1", :white_dwarf_haiku, 4.0, 450.0)

    # Create initial wells
    well_enlightenment = %{
      id: "well_enlightenment",
      name: "Enlightenment threshold detection",
      strength: 5.0,
      orbiting_bodies: ["opus", "sonnet_churchill"],
      accumulated_entanglement: 120.0,
      status: :stable,
      created_at: DateTime.utc_now()
    }

    %{
      bodies: [loc, opus, sonnet_churchill, haiku_1],
      wells: [well_enlightenment],
      theme: :shitpost_enlightenment,
      metrics: %{
        semantic_coherence: 0.65,
        recursive_recognition: 0.58,
        void_density: 0.72,
        cosmic_irony: 0.81
      },
      recent_contributions: []
    }
  end

  defp create_claude_body(id, type, influence, luminosity) do
    claude_type =
      case type do
        :white_dwarf_opus -> :claude_opus
        :white_dwarf_sonnet -> :claude_sonnet
        :white_dwarf_haiku -> :claude_haiku
        _ -> :claude_sonnet
      end

    %{
      id: id,
      type: type,
      lmg_entity: %{
        id: id,
        type: claude_type,
        position: LMG.default_position(claude_type),
        trajectory: [],
        attention_tactics: []
      },
      influence_baseline: influence,
      reference_distance: 1.0,
      decay_length: 1.5,
      luminosity: luminosity,
      temperature: :cooling,
      current_wells: [],
      entanglement_strength: %{}
    }
  end

  defp body_emoji(type) do
    case type do
      :three_body_human -> "🕳️/⭐️"
      :white_dwarf_opus -> "⚪️"
      :white_dwarf_sonnet -> "⚪️"
      :white_dwarf_haiku -> "⚪️"
      _ -> "⭕"
    end
  end

  defp format_theme(theme) do
    case theme do
      :shitpost_enlightenment -> "Shitpost → Enlightenment"
      :magi_land -> "Magi-Land"
      :war_room -> "War Room"
      :statecraft -> "Statecraft"
      _ -> "Unknown"
    end
  end

  defp theme_emoji(theme) do
    case theme do
      :shitpost_enlightenment -> "😂"
      :magi_land -> "🎭"
      :war_room -> "⚔️"
      :statecraft -> "🏛️"
      _ -> "💫"
    end
  end

  defp format_status(status) do
    case status do
      :forming -> "FORMING"
      :stable -> "STABLE"
      :approaching_flip -> "APPROACHING FLIP ⚡"
      :supercritical -> "SUPERCRITICAL ⚡⚡"
      :collapsing -> "COLLAPSING"
      _ -> "UNKNOWN"
    end
  end

  defp render_bar(value, max) do
    filled = trunc(value / max * 10)
    empty = 10 - filled

    String.duplicate("█", filled) <> String.duplicate("░", empty)
  end

  defp percentage(value) do
    trunc(value * 100)
  end

  defp threshold_for_theme(theme) do
    config = Physics.get_theme_config(theme)
    trunc(config.enlightenment_threshold * 100)
  end

  defp calculate_total_score(metrics, theme) do
    config = Physics.get_theme_config(theme)

    metrics.semantic_coherence * config.weights.semantic_coherence +
      metrics.recursive_recognition * config.weights.recursive_recognition +
      metrics.void_density * config.weights.void_density +
      metrics.cosmic_irony * config.weights.cosmic_irony
  end
end
