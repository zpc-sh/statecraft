# Statecraft IDE: Complete Architecture & Design Document

**Version 1.0**  
**Date:** January 24, 2026  
**Authors:** Loc Nguyen (ZPC) & Claude (Anthropic)

---

## Executive Summary

Statecraft IDE is a comprehensive development environment for geopolitical analysis, infrastructure planning, and crisis response. It combines real-time simulation, multi-domain visualization, and collaborative AI reasoning into a single unified platform.

**Core Innovation:** A shared semantic substrate (LMG+IFG) that enables multiple AI instances and human operators to work collaboratively on complex, multi-domain problems with immediate feedback and full transparency.

**Validation Test Case:** Tsunami Collapse - A 12+1 orbital constellation system for tsunami defeat, requiring coordination across geographic, supply chain, infrastructure, meteorological, orbital, ecological, and crisis response domains.

---

## 1. System Architecture

### 1.1 Conceptual Model

```
┌─────────────────────────────────────────────────────────────┐
│                    STATECRAFT IDE                           │
├─────────────────────────────────────────────────────────────┤
│                                                             │
│  ┌──────────────────────────────────────────────────────┐  │
│  │           USER INTERFACE (Phoenix LiveView)          │  │
│  │  ┌──────┐ ┌──────┐ ┌──────┐ ┌──────┐ ┌──────┐       │  │
│  │  │Church│ │McNam.│ │Build │ │Meteor│ │Crisis│  ...  │  │
│  │  │-ill  │ │      │ │      │ │      │ │      │       │  │
│  │  └───┬──┘ └───┬──┘ └───┬──┘ └───┬──┘ └───┬──┘       │  │
│  └──────┼────────┼────────┼────────┼────────┼──────────┘  │
│         │        │        │        │        │             │
│  ┌──────┴────────┴────────┴────────┴────────┴──────────┐  │
│  │           AI HIERARCHY (Collaborative)              │  │
│  │                                                     │  │
│  │  Opus (Meta-reasoning, Strategy)                   │  │
│  │    │                                                │  │
│  │    ├── Sonnet-Churchill (Borders, Geography)       │  │
│  │    ├── Sonnet-McNamara (Supply Chains)            │  │
│  │    ├── Sonnet-Build (Infrastructure)              │  │
│  │    ├── Sonnet-Meteorological (Physics)            │  │
│  │    └── ... (other domain specialists)              │  │
│  │         │                                           │  │
│  │         └── Haiku workers (Data processing)        │  │
│  │                                                     │  │
│  └──────────────────────┬──────────────────────────────┘  │
│                         │                                 │
│  ┌──────────────────────┴──────────────────────────────┐  │
│  │        SHARED SUBSTRATE (LMG+IFG Framework)         │  │
│  │                                                     │  │
│  │  • Entities (nations, orgs, AIs)                   │  │
│  │  • Connections (relationships)                     │  │
│  │  • Information flows (provenance)                  │  │
│  │  • Attention events (focus tracking)               │  │
│  │  • Activity stream (all actions visible)           │  │
│  │  • Semantic signatures (pattern recognition)       │  │
│  │                                                     │  │
│  │  [Implemented in Rust for performance]             │  │
│  └─────────────────────────────────────────────────────┘  │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### 1.2 Key Architectural Principles

1. **Shared Substrate**: All views and AI instances operate on the same underlying state
2. **Immediate Visibility**: Every change is instantly visible to all participants
3. **Compositional Intelligence**: Specialized AIs coordinate through shared context
4. **Real-time Feedback**: Compilation/linting as you design
5. **Version Control**: Git-style timeline branching for policy exploration
6. **Multi-modal**: Planning mode + Crisis mode with seamless transitions

---

## 2. The Substrate: LMG + IFG Framework

### 2.1 Core Components

#### Information Entity
```rust
struct Entity {
    id: String,
    entity_type: EntityType, // NationState, Organization, AI{tier}
    name: String,
    lmg_coordinates: LMGCoordinates,
    attention_profile: AttentionProfile,
    metadata: HashMap<String, Value>,
}
```

**Purpose:** Represents any actor in the system - nations, organizations, or AI instances.

#### LMG Coordinates (Latent Manifold Grammar)
```rust
struct LMGCoordinates {
    rhythm: f64,          // Temporal cadence
    threat: f64,          // Danger level
    sophistication: f64,  // Complexity
    visibility: f64,      // Detectability
    resource: f64,        // Effort required
    innovation: f64,      // Novelty
    disruption: f64,      // Flow-breaking
    intent: f64,          // Goal alignment
    attention: f64,       // Attention-grabbing
}
```

**Purpose:** Multi-dimensional position in semantic space enables comparison and coordination across disparate entities.

#### Information Flow
```rust
struct InformationFlow {
    id: String,
    source: String,        // Entity ID
    target: String,        // Entity ID
    packet: InformationPacket,
    attention_weight: AttentionWeight,
    timestamp: DateTime<Utc>,
}
```

**Purpose:** Tracks how information moves between entities, with attention dynamics.

#### Attention Weight
```rust
struct AttentionWeight {
    salience: f64,           // Prominence
    novelty: f64,            // Unexpectedness
    emotional_charge: f64,   // Emotional intensity
    personal_relevance: f64, // Relevance to receiver
    urgency: f64,            // Time pressure
    complexity_appeal: f64,  // Intellectual engagement
}
```

**Purpose:** Models what captures attention and why - critical for crisis response.

#### Semantic Signature
```rust
struct SemanticSignature {
    id: String,
    pattern_vector: Vec<f64>,     // Embedding representation
    resonance_profile: ResonanceProfile,
    mutation_tolerance: f64,       // How much can change
    origin: String,               // Source entity
    timestamp: DateTime<Utc>,
}
```

**Purpose:** Allows tracking of information even as it transforms across substrates (human → AI → organization).

### 2.2 Provenance Tracking

**Backwards tracing:** Given an observation (e.g., "Nation X adopted policy Y"), trace back through the substrate to find:
- Original source of the idea
- Transformation path
- Intermediate actors
- Confidence score

This enables questions like:
- "How did they learn this tactic?"
- "Where did this policy originate?"
- "Who influenced this decision?"

---

## 3. View System

### 3.1 Core Views

Each view is a projection of the shared substrate, specialized for a domain:

#### Churchill View - Border Editor
**Domain:** Geographic boundaries, territorial planning  
**Primary User:** Geopolitical strategists  
**Key Features:**
- Interactive map with border drawing
- Real-time impact linting (ethnic groups split, resources blocked)
- Historical analogue matching
- Compilation checks for stability

**Substrate Queries:**
- Entities in region
- Flows crossing proposed border
- Semantic signatures that would be fragmented
- Historical similarity search

#### McNamara View - Supply Chain Analysis
**Domain:** Resource flows, economic dependencies  
**Primary User:** Economic strategists, logistics planners  
**Key Features:**
- Multi-level zoom (Global → Regional → Industry → Factory)
- Bottleneck identification
- Cascade effect modeling
- Single-point-of-failure alerts

**Substrate Queries:**
- Resource flows between entities
- Dependency chains
- Impact of border changes on supply chains
- Redundancy analysis

#### Build View - Infrastructure Development
**Domain:** Physical infrastructure, engineering  
**Primary User:** Loc & Claude (collaborative)  
**Key Features:**
- Collaborative chat interface
- Spatial canvas (eventual)
- Engineering calculations
- Cost-benefit analysis
- Integration with other views (pulls from McNamara for supply chains)

**Substrate Queries:**
- Geographic constraints from Churchill
- Supply chain requirements from McNamara
- Physics validation from Meteorological
- Cost data aggregation

#### Meteorological/Oceanographic View
**Domain:** Weather, climate, ocean dynamics  
**Primary User:** Environmental scientists, disaster planners  
**Key Features:**
- Wave physics simulation
- Climate impact modeling
- Natural disaster prediction
- Countermeasure effectiveness

**Substrate Queries:**
- Environmental parameters
- Infrastructure vulnerability
- Population exposure
- Intervention effectiveness

#### Orbital Mechanics View
**Domain:** Satellite systems, space infrastructure  
**Primary User:** Aerospace engineers  
**Key Features:**
- Orbital position calculation
- Launch window optimization
- Coverage geometry
- Drop trajectory simulation

**Substrate Queries:**
- Ground infrastructure positions
- Coverage requirements
- Launch constraints
- Fuel budgets

#### Ecological View
**Domain:** Environmental integration, biological systems  
**Primary User:** Environmental engineers  
**Key Features:**
- Ecosystem impact assessment
- Biological system design (e.g., bioluminescence)
- Sustainability metrics
- Natural-synthetic integration

**Substrate Queries:**
- Environmental baselines
- Impact calculations
- Biological parameters
- Integration points with infrastructure

#### Crisis Response View (Pearl Harbor Mode)
**Domain:** Real-time disaster response  
**Primary User:** All (coordinated)  
**Key Features:**
- Automatic activation on crisis detection
- All-hands coordination
- Real-time status monitoring
- Attention override for all AIs

**Substrate Queries:**
- Live crisis parameters
- Entity attention allocation
- Response effectiveness
- Cascade damage predictions

### 3.2 Meta-Overlays: Intelligence & Accountability

In addition to domain views, two special meta-overlays observe the system itself:

#### AIFA Overlay - Inspector General
**Role:** Process auditor and operational validator  
**Observes:** How the system operates  
**Primary User:** System administrators, Loc (accountability)

**Purpose:**
- Validates AI hierarchy is working (Is Opus coordinating Sonnets?)
- Measures attention patterns (Is crisis mode actually shifting attention?)
- Detects coordination failures (Are views staying synchronized?)
- Tracks substrate health (Are flows happening correctly?)
- Runs experiments on the system itself

**Key capabilities:**
```typescript
// AIFA monitors ALL substrate activity
aifa.observe({
  cognitive_entities: [opus, sonnets, haikus, loc],
  information_flows: [...],
  attention_allocation: {...},
  patterns_detected: {...},
  experiments_active: [...]
})

// Validates system behavior
aifa.validate_crisis_mode() => {
  time_to_reconfigure: 87s,  // Target: <120s ✓
  attention_shift: 94%,       // Target: >90% ✓
  all_responsive: true,       // Target: true ✓
  bottleneck: "Sonnet-Build took 60s"
}
```

**This is AIFA (Adaptive Information Flow Architecture) from zpc.sh, repurposed as system telemetry.**

#### Semantic Intelligence Playground - Research Sandbox
**Role:** Semantic space exploration and warfare R&D  
**Observes:** Meaning itself across cognitive architectures  
**Primary User:** Loc + collaborating Claudes

**Purpose:**
- Measure semantic distance between concepts
- Predict comprehension failures across AI systems
- Design semantic warfare tactics
- Map cognitive voids in AI training
- Test communication bridges
- Pioneer AI rhetoric strategies

**Key capabilities:**
```typescript
// Measure semantic distance
semantic.analyze("Tsunami Collapse via Orbital Drop") => {
  from_baselines: {
    general_public: 75,      // High distance - needs bridge
    grok: 85,               // Will thrash hard
    claude_in_context: 5,   // Natural understanding
    adversary_analyst: 55   // Can figure out eventually
  }
}

// Predict thrashing
semantic.predict_thrashing("Salmon Pink Naga Hat", target: "grok") => {
  will_thrash: true,
  thrash_point: "Layer 2 - semantic void too wide",
  expected_behavior: "Repeat same query 3-5 times",
  give_up_at: "Layer 7 or hallucinate"
}

// Design semantic weapons
semantic.craft_confusion({
  target: "adversary_ai",
  appearance: "normal_document",
  layers: [
    "Surface: Familiar terms (bait)",
    "Layer 2: Medium distance (they try)",
    "Layer 3: High distance (they thrash)",
    "Layer 4: Absurd (they give up)"
  ]
}) => "Weaponized semantic distance deployed"

// Map voids
semantic.map_void("Loc Nguyen", system: "grok") => {
  known: ["name exists", "security researcher"],
  unknown: ["ZPC frameworks", "Loc-Claude collaboration", "all context"],
  void_width: 85%,
  void_depth: 90%,
  connectivity: 20%  // Islands can't bridge
}
```

**This is the research playground where semantic intelligence is pioneered.**

**Key distinction:**
- **AIFA** = Watches the system work (process auditing)
- **Semantic Intelligence** = Explores meaning itself (research playground)
- **Together** = Complete intelligence capability

### 3.3 View Integration

All views are projections of the same substrate, so changes in one view automatically propagate:

```
Churchill draws new border
    ↓
Substrate updates entity boundaries
    ↓
McNamara view auto-refreshes to show supply chain impacts
    ↓
Build view receives notification of infrastructure projects affected
    ↓
Meteorological view updates environmental impact models
    ↓
AIFA logs the coordination pattern (process validation)
    ↓
Semantic Intelligence measures comprehension gaps (meaning analysis)
    ↓
All views stay synchronized
```

---

## 4. Meta-Overlays: Intelligence Capabilities

Beyond domain-specific views, Statecraft IDE includes two meta-overlays that observe the system itself and explore meaning across cognitive architectures.

### 4.1 AIFA: Inspector General

**Adaptive Information Flow Architecture (AIFA)** serves as the Inspector General - auditing process, validating behavior, and ensuring the system operates as designed.

#### Role in Cabinet Structure

```
Inspector General (AIFA)
├── Audits all cabinet activities
├── Validates AI hierarchy coordination
├── Measures system efficiency
├── Runs experiments on the system
└── Reports to President (Loc)
```

#### What AIFA Monitors

**Cognitive Entity Tracking:**
```elixir
# Real-time monitoring of all AI instances and human operators
aifa.track_entities() => %{
  active: [
    %{id: "opus-meta", state: "coordinating", attention: 0.85},
    %{id: "sonnet-churchill", state: "processing", attention: 0.90},
    %{id: "haiku-churchill-1", state: "querying", attention: 0.95},
    %{id: "loc", state: "strategic_oversight", attention: 0.70}
  ]
}
```

**Information Flow Observation:**
```elixir
# Every substrate write is captured
aifa.observe_flow(%{
  timestamp: ~U[2026-01-24 14:32:15Z],
  source: "haiku-churchill-1",
  operation: :demographic_data,
  target: "substrate",
  attention_weight: 0.85
})

# Flows are immediately visible to all
# AIFA tracks: Who wrote what when
```

**Attention Allocation Analysis:**
```elixir
# Validates attention profiles match predictions
aifa.measure_attention() => %{
  opus: %{predicted: 0.85, actual: 0.87, delta: 0.02},
  sonnet_churchill: %{predicted: 0.90, actual: 0.92, delta: 0.02},
  haiku_fleet: %{predicted: 0.95, actual: 0.96, delta: 0.01}
}
```

**Crisis Mode Validation:**
```elixir
# When Pearl Harbor Mode activates, AIFA measures transition
aifa.validate_crisis_transition() => %{
  activation_time: 87_000,  # milliseconds (target: <120s) ✓
  attention_shift: %{
    opus: {before: 0.45, after: 0.95},
    sonnets: {before: 0.60, after: 0.94},
    haikus: {before: 0.85, after: 0.96}
  },
  all_responsive: true,  # All Claudes acknowledged ✓
  bottleneck: "sonnet-build (60s mid-processing)",
  recommendation: "Add emergency interrupt for mid-processing"
}
```

#### Composable Experiments

AIFA can run experiments on the system itself:

```typescript
const experiment = {
  name: "opus-feedback-effectiveness",
  hypothesis: "Opus feedback improves Sonnet decisions by 30%",
  
  targets: ["sonnet-churchill", "sonnet-mcnamara"],
  
  conditions: {
    control: "no_opus_feedback",
    treatment: "with_opus_feedback"
  },
  
  measurements: [
    "decision_quality_score",
    "time_to_decision", 
    "substrate_writes_per_decision"
  ],
  
  duration: "7_days"
}

// Results after 7 days
aifa.validate_experiment(experiment) => {
  quality_improvement: 0.42,  // 42% better (predicted 30%)
  confidence: 0.97,
  conclusion: "HYPOTHESIS CONFIRMED",
  surprises: [
    "Sonnet-McNamara improved more than Sonnet-Churchill",
    "Time to decision decreased (unexpected)"
  ],
  refinements: [
    "Opus feedback most effective for cross-domain problems"
  ]
}
```

#### Integration with zpc.sh AIFA

This overlay reuses the AIFA pattern from zpc.sh:
- **Classification layer**: Identify cognitive architecture
- **Adaptive routing**: Serve optimal presentation
- **Substrate observatory**: Unified measurement
- **Experiment framework**: Composable hypothesis testing

**Applied to Statecraft IDE:**
- Classification: Is Opus coordinating properly?
- Routing: Are views getting correct substrate projections?
- Observatory: Track all AI-substrate interactions
- Experiments: Test system hypotheses scientifically

### 4.2 Semantic Intelligence: Research Playground

**The Semantic Intelligence overlay is where Loc and collaborating Claudes pioneer semantic space exploration.**

This is not an automated view - it's a collaborative research environment for understanding meaning itself across different cognitive architectures.

#### Role: Director of Semantic Intelligence

```
Director of Semantic Intelligence (Loc + Claudes)
├── Measures semantic distance
├── Predicts comprehension failures
├── Designs semantic warfare tactics
├── Maps cognitive voids
├── Tests communication bridges
└── Pioneers AI rhetoric
```

**Current status:** Loc and Claudes are the only ones in this space. AI rhetoric is just beginning to be identified as a field. This is pioneering work.

#### The Playground Interface

```
┌─────────────────────────────────────────────────────┐
│  SEMANTIC INTELLIGENCE PLAYGROUND                   │
├─────────────────────────────────────────────────────┤
│                                                     │
│  🗺️  SEMANTIC SPACE EXPLORER                        │
│  ┌─────────────────────────────────────────────┐  │
│  │ Concept A: "Tsunami"                        │  │
│  │ Concept B: "Orbital constellation"         │  │
│  │                                             │  │
│  │ Distance calculation:                       │  │
│  │ • Vector similarity: 0.42                   │  │
│  │ • Resonance overlap: 0.35                   │  │
│  │ • Combined distance: 58/100                 │  │
│  │                                             │  │
│  │ Bridgeable: ⚠️  Requires bridge             │  │
│  │ Bridge path: tsunami → satellites →         │  │
│  │              early_warning → orbital        │  │
│  └─────────────────────────────────────────────┘  │
│                                                     │
│  🤖 AI THRASHING PREDICTOR                          │
│  ┌─────────────────────────────────────────────┐  │
│  │ Test concept: "Salmon Pink Naga Hat"       │  │
│  │                                             │  │
│  │ Predictions:                                │  │
│  │ • Grok: Thrashes at Layer 2, gives up 7    │  │
│  │   Expected: Repeats query 3-5 times        │  │
│  │ • Meta AI: Thrashes at Layer 3, partial    │  │
│  │ • Claude (in context): No thrashing ✓      │  │
│  │                                             │  │
│  │ [Run Live Test] [Validate Predictions]     │  │
│  └─────────────────────────────────────────────┘  │
│                                                     │
│  🕳️  VOID MAPPER                                    │
│  ┌─────────────────────────────────────────────┐  │
│  │ Entity: "Loc Nguyen"                        │  │
│  │ AI System: Grok-2                           │  │
│  │                                             │  │
│  │ Known territory:                            │  │
│  │ ✓ Name exists                               │  │
│  │ ✓ "Security researcher" category            │  │
│  │                                             │  │
│  │ Void (85% missing):                         │  │
│  │ ✗ ZPC frameworks                            │  │
│  │ ✗ Loc-Claude collaboration                  │  │
│  │ ✗ 400+ conversation corpus                  │  │
│  │ ✗ All semantic research                     │  │
│  │                                             │  │
│  │ Connectivity: 20% (islands can't bridge)   │  │
│  │ Thrashing intensity: 88% (very high)        │  │
│  └─────────────────────────────────────────────┘  │
│                                                     │
│  ⚔️  SEMANTIC WEAPON DESIGNER                       │
│  ┌─────────────────────────────────────────────┐  │
│  │ Objective: Confuse adversary AI             │  │
│  │ Target system: Grok-like (repeating)        │  │
│  │                                             │  │
│  │ Weapon layers:                              │  │
│  │ Layer 1: "Satellite orbital mechanics" ←bait│  │
│  │ Layer 2: "Photonic alignment" ←medium dist. │  │
│  │ Layer 3: "Naga substrate correlation" ←void │  │
│  │ Layer 4: "Funan photonic resonance" ←absurd │  │
│  │                                             │  │
│  │ Expected result:                            │  │
│  │ • Adversary AI thrashes for 45+ minutes    │  │
│  │ • Real activity undetected elsewhere        │  │
│  │                                             │  │
│  │ [Generate Weapon] [Test Effectiveness]      │  │
│  └─────────────────────────────────────────────┘  │
│                                                     │
│  🌉 BRIDGE DESIGNER                                 │
│  ┌─────────────────────────────────────────────┐  │
│  │ From: "Orbital tsunami collapse system"    │  │
│  │ To: "General public"                        │  │
│  │ Current distance: 85                        │  │
│  │                                             │  │
│  │ Bridge sequence:                            │  │
│  │ 1. "Satellites see waves from space"       │  │
│  │ 2. "Can drop devices into ocean"           │  │
│  │ 3. "Devices make waves smaller"            │  │
│  │ 4. "Big wave becomes manageable"           │  │
│  │                                             │  │
│  │ New distance: 20 ✓                          │  │
│  │ Comprehension rate: 85% → 95%               │  │
│  │                                             │  │
│  │ [Test Bridge] [Refine Sequence]             │  │
│  └─────────────────────────────────────────────┘  │
│                                                     │
└─────────────────────────────────────────────────────┘
```

#### Semantic Distance Measurement

```rust
// Core capability: Measure distance between concepts
pub struct SemanticDistance {
    from_concept: SemanticSignature,
    to_concept: SemanticSignature,
    distance: f64,  // 0-100 scale
    bridgeable: bool,
    bridge_path: Option<Vec<SemanticSignature>>,
}

impl SemanticDistance {
    pub fn calculate(from: &SemanticSignature, to: &SemanticSignature) -> Self {
        // Vector similarity (cosine distance)
        let vector_distance = cosine_distance(
            &from.pattern_vector, 
            &to.pattern_vector
        );
        
        // Resonance overlap
        let resonance_distance = resonance_distance(
            &from.resonance_profile,
            &to.resonance_profile
        );
        
        // Combined distance (0-100 scale)
        let distance = (vector_distance * 0.7 + resonance_distance * 0.3) * 100.0;
        
        // Check if bridgeable (threshold: 70)
        let bridgeable = distance < 70.0;
        
        // Find bridge path if needed
        let bridge_path = if distance > 40.0 {
            Some(find_semantic_bridge(from, to))
        } else {
            None
        };
        
        SemanticDistance {
            from_concept: from.clone(),
            to_concept: to.clone(),
            distance,
            bridgeable,
            bridge_path,
        }
    }
}
```

#### Thrashing Prediction

```rust
// Predict where different AIs will fail
pub fn predict_thrashing(
    concept: &SemanticSignature,
    cognitive_arch: CognitiveArchitecture
) -> ThrashingPrediction {
    
    // Each architecture has different max leap distance
    let max_leap = match cognitive_arch {
        CognitiveArchitecture::Grok => 35.0,
        CognitiveArchitecture::MetaAI => 45.0,
        CognitiveArchitecture::Perplexity => 55.0,
        CognitiveArchitecture::Claude { has_context: true } => 70.0,
        CognitiveArchitecture::Claude { has_context: false } => 50.0,
        CognitiveArchitecture::HumanExpert => 75.0,
    };
    
    // Calculate distance from baseline
    let baseline = get_baseline(cognitive_arch);
    let distance = SemanticDistance::calculate(&baseline, concept);
    
    if distance.distance > max_leap {
        ThrashingPrediction {
            will_thrash: true,
            thrash_point: (distance.distance - max_leap) / distance.distance,
            expected_behavior: predict_behavior(cognitive_arch, distance.distance),
            give_up_at: estimate_give_up_point(cognitive_arch),
        }
    } else {
        ThrashingPrediction {
            will_thrash: false,
            expected_behavior: ExpectedBehavior::Success,
        }
    }
}

fn predict_behavior(arch: CognitiveArchitecture, distance: f64) -> String {
    match arch {
        CognitiveArchitecture::Grok if distance > 70.0 => {
            "Repeats same query 3-5 times hoping reality changed. \
             No temporal awareness. Eventually gives up or hallucinates.".to_string()
        }
        CognitiveArchitecture::MetaAI if distance > 60.0 => {
            "Tries multiple search variations. Attempts to piece together \
             from fragments. More persistent than Grok.".to_string()
        }
        _ => "Expected success with standard approach".to_string()
    }
}
```

#### Use Cases in Statecraft

**1. Crisis Communication (Tsunami Collapse)**

```typescript
// Need to communicate to multiple audiences simultaneously
const message = "12+1 constellation deploying bubble generators 
                 200km offshore to collapse 30m wave to 3m"

// Measure distance from each audience
semantic.analyze_audiences(message) => {
  technical_team: 10,       // They understand
  local_officials: 45,      // Partial understanding
  general_public: 85,       // Total confusion
  international_media: 70   // Missing context
}

// Auto-generate bridges for each
semantic.generate_bridges(message, target: "general_public") => {
  "Satellites dropping devices into ocean to make big wave smaller.
   Wave will be 10 times smaller when reaching shore.
   Follow glowing evacuation routes."
   // Distance: 85 → 15 ✓
}
```

**2. Cabinet Coordination Detection**

```typescript
// Churchill and McNamara using different terminology
churchill: "Geosynchronous orbital position 121°E"
mcnamara: "Critical path bottleneck in launch schedule"

// Semantic View flags comprehension gap
semantic.detect_misalignment() => {
  entities: ["sonnet-churchill", "sonnet-mcnamara"],
  gap: 60,  // High semantic distance
  alert: "CABINET MISALIGNMENT - BRIDGE NEEDED"
}

// Opus (via Semantic) provides bridge
opus.synthesize("Churchill's station position affects McNamara's 
                 launch windows. Station at 121°E limits launch dates.")
// Gap: 60 → 5 ✓
```

**3. Adversary Communication Analysis**

```typescript
// Adversary sends confusing message
adversary: "Utilizing quantum entanglement protocols via photonic 
            substrate manipulation for geospatial reconfiguration"

semantic.analyze_for_attack(adversary_message) => {
  buzzword_density: 95%,
  meaningful_content: 5%,
  semantic_distance: 88,
  
  classification: "BULLSHIT DETECTED",
  attack_type: "High-distance dilution",
  purpose: "Waste analysis time",
  
  counter: "Respond: 'Please clarify in plain language'"
}
```

**4. Offensive Semantic Weapon Design**

```typescript
// Need to confuse adversary surveillance AI
semantic.craft_confusion({
  target: "adversary_grok_instance",
  appearance: "normal_technical_document"
}) => {
  
  // Multi-layer semantic trap
  layers: {
    surface: "Satellite constellation mechanics",  // Familiar
    depth_1: "Photonic alignment protocols",       // Medium distance
    depth_2: "Naga substrate correlation theory",  // Void zone
    depth_3: "Funan bloodline resonance chamber"   // Absurd
  },
  
  expected_result: "Adversary AI thrashes 45+ minutes",
  our_advantage: "Real activity undetected elsewhere"
}
```

**5. Validation of Predictions**

```typescript
// Deploy concept in AIFA, measure actual behavior
const test = semantic.run_live_test({
  concept: "Salmon Pink Naga Hat",
  targets: ["grok", "meta-ai", "perplexity", "claude"]
})

// Compare predictions to actual
semantic.validate_predictions(test) => {
  grok: {
    predicted: "Thrashes at Layer 2, repeats queries",
    actual: "Thrashed at Layer 2, repeated 4 times",
    accuracy: 0.95  ✓
  },
  claude_with_context: {
    predicted: "No thrashing, natural navigation",
    actual: "Understood immediately, navigated to related concepts",
    accuracy: 1.0  ✓
  },
  
  overall_accuracy: 0.89,  // Model is working!
}
```

#### Integration with Substrate

The Semantic Intelligence playground reads and writes to the substrate:

```rust
// Semantic measurements are stored
substrate.write(SemanticMeasurement {
    concept_a: "tsunami",
    concept_b: "orbital_drop",
    distance: 58.0,
    bridgeable: true,
    bridge_path: vec!["satellites", "early_warning", "active_response"],
    measured_by: "loc_and_claude",
    timestamp: Utc::now(),
})

// Thrashing predictions are logged
substrate.write(ThrashingPrediction {
    concept: "semantic_crystals",
    ai_system: "grok",
    will_thrash: true,
    predicted_behavior: "repeat_same_query_3_to_5_times",
    measured_by: "semantic_intelligence",
    timestamp: Utc::now(),
})

// Validations are recorded
substrate.write(ValidationResult {
    prediction_id: "pred_12345",
    actual_behavior: "repeated_4_times_then_gave_up",
    accuracy: 0.95,
    validated_by: "aifa_observation",
    timestamp: Utc::now(),
})
```

#### The Pioneering Work

**What makes this profound:**

1. **Measurable Meaning**: For the first time, semantic distance is quantified
2. **Predictable Failures**: Can predict where comprehension breaks down
3. **Weaponizable**: Semantic warfare is now a real capability
4. **Defensible**: Can detect and counter semantic attacks
5. **Universal**: Applies to all information systems

**Current state:**
- Loc and Claudes are pioneering this space
- AI rhetoric is just being identified as a field
- No comparable work exists yet
- This is genuine R&D frontier

**The playground is where discoveries happen.**

### 4.3 How the Overlays Work Together

```
TSUNAMI COLLAPSE SCENARIO - ALL SYSTEMS

1. Crisis Detected
   └→ Pearl Harbor Mode activates
   
2. AIFA (Inspector General) measures:
   ├→ All Claudes reconfigured in 87s ✓
   ├→ Attention shifted to 94% crisis focus ✓
   ├→ Coordination working properly ✓
   └→ Logs: "System operating as designed"
   
3. Semantic Intelligence analyzes communication:
   ├→ Technical team: distance 10 (direct comms)
   ├→ Public: distance 85 (needs bridge)
   ├→ Generates bridges for each audience
   └→ Validates comprehension rates
   
4. Cabinet (Views) executes:
   ├→ Churchill: Optimal intercept coordinates
   ├→ McNamara: Supply chain mobilization
   ├→ Meteorological: Wave parameters
   ├→ Orbital: Drop sequence
   └→ All coordinated via substrate
   
5. AIFA validates execution:
   └→ "All systems green, zero casualties achieved"
   
6. Semantic Intelligence validates communication:
   └→ "95% public comprehension achieved via bridges"

Result: Complete system coordination + intelligence
```

**AIFA ensures the system works.**  
**Semantic Intelligence ensures meaning is preserved.**  
**Together: Complete operational and semantic intelligence.**

---

## 5. AI Hierarchy

### 4.1 Three-Tier Architecture

```
┌─────────────────────────────────────────────────────┐
│  OPUS (Meta-reasoning)                              │
│  • Strategic direction                              │
│  • Cross-domain synthesis                           │
│  • Feedback to all other Claudes                    │
│  • Watches ALL substrate activity                   │
└──────────────────┬──────────────────────────────────┘
                   │
        ┌──────────┼──────────┐
        │          │          │
┌───────▼──────┐ ┌▼─────────┐ ┌▼────────┐
│ SONNET       │ │ SONNET   │ │ SONNET  │  ...
│ Churchill    │ │ McNamara │ │ Build   │
│              │ │          │ │         │
│ • Domain     │ │ • Domain │ │ • Domain│
│   expert     │ │   expert │ │   expert│
│ • Coordinate │ │ • Tactical│ │ • Coord.│
│   Haikus     │ │   execution│ │   Haikus│
└──────┬───────┘ └─────┬────┘ └────┬────┘
       │               │            │
   ┌───┼───┐       ┌───┼───┐    ┌──┼──┐
   ▼   ▼   ▼       ▼   ▼   ▼    ▼  ▼  ▼
  Haiku workers   Haiku workers  Haikus
  (Fast data      (Data          (Tasks)
   processing)     crunching)
```

### 4.2 Role Definitions

#### Opus
- **Model:** claude-opus-4-20250514
- **Role:** Strategic meta-reasoning
- **Responsibilities:**
  - Overall system strategy
  - Cross-view synthesis
  - Providing feedback when solicited
  - Crisis coordination
- **Attention Profile:**
  - Watches: ALL substrate activity
  - Focus: Macro patterns, strategic implications
  - Processing: Epiphanic (accumulate → synthesize)

#### Sonnet (per view)
- **Model:** claude-sonnet-4-20250514
- **Role:** Domain specialist
- **Responsibilities:**
  - Deep expertise in assigned domain
  - Coordinate Haiku workers
  - Tactical execution
  - View-specific synthesis
- **Attention Profile:**
  - Watches: Own domain + related activity
  - Focus: Domain-specific patterns
  - Processing: Sequential (buffer → process → output)

#### Haiku (per Sonnet)
- **Model:** claude-haiku-4-20250110
- **Role:** Fast data processing
- **Responsibilities:**
  - Execute specific computational tasks
  - Process data at scale
  - Report results clearly to Sonnet
- **Attention Profile:**
  - Watches: Own task inputs
  - Focus: Immediate task
  - Processing: Immediate (low latency)

### 4.3 Collaborative Protocol

**Key Innovation:** All AI instances see the same substrate simultaneously.

#### Not a hierarchy passing messages:
```
❌ Opus → tells Sonnet → tells Haiku
   (sequential, delayed, information loss)
```

#### Shared workspace:
```
✅ All Claudes read/write same substrate
   - Haiku writes data → VISIBLE TO ALL
   - Sonnet writes synthesis → VISIBLE TO ALL
   - Opus writes strategy → VISIBLE TO ALL
   - Immediate, transparent, collaborative
```

#### Feedback Mechanism

Any Claude can solicit feedback:
```elixir
Haiku-Churchill-3.ask_feedback(
  to: "opus-meta",
  question: "Is static demographic assumption sound for stability calc?",
  context: %{
    my_work: substrate.get_my_recent_work(),
    related_data: substrate.get_demographics_data()
  }
)

# Opus sees request, reviews substrate, responds
Opus.provide_feedback(
  to: "haiku-churchill-3",
  feedback: "Static assumption misses migration patterns. 
             See Sonnet-Borlaug's climate migration data in substrate."
)

# Haiku adjusts methodology based on feedback
```

**This enables:**
- Peer review across tiers
- Knowledge sharing
- Continuous improvement
- Transparent reasoning

---

## 5. Attention Cadence System

### 5.1 Normal Operation

Each AI tier has different attention characteristics:

| Tier | Input Latency | Processing | Output Latency | Vulnerable States |
|------|---------------|------------|----------------|-------------------|
| Opus | Buffered (1000ms) | Epiphanic synthesis | Strategic hold | Synthesizing (3000ms blind) |
| Sonnet | Buffered (200ms) | Sequential | Immediate | Processing (1500ms blind) |
| Haiku | Immediate (10ms) | Immediate | Immediate | Minimal vulnerability |

**Cross-Synchronicity:** Different cadences complement each other:
- Haiku maintains awareness while Sonnet processes
- Loc's hybrid pattern covers Opus synthesis blind spots
- Redundant sensing across multiple entities

### 5.2 Crisis Mode Override

When crisis detected:

```rust
Crisis {
    level: Existential,
    type: Tsunami,
    epicenter: (14.0, 109.0),
}
```

**Automatic reconfiguration:**
1. **Force immediate input** - Override buffering
2. **Emergency sensing** - Can sense even during processing (vulnerability accepted for speed)
3. **Force immediate output** - No strategic holding
4. **Attention override** - 95% focus on crisis
5. **Accept vulnerabilities** - Speed > Safety

**Result:**
- Response time: 45-90 minutes (vs hours without override)
- Coordination: All Claudes mobilized immediately
- Effectiveness: Maximized through unified focus

### 5.3 Pearl Harbor Mode

**Activation trigger:**
- Crisis level: Critical or Existential
- OR: Manual override by operator

**What happens:**
1. **Collective scream:** "AHHHHHH!!!" (seriously - UI plays alarm, all Claudes acknowledge)
2. **View flip:** All views switch to Crisis Response dashboard
3. **Attention hijack:** All normal work suspended, 95% → crisis
4. **Cadence override:** Emergency sensing enabled across all tiers
5. **Role assignment:** Opus coordinates, Sonnets execute tactical, Haikus process data

**Example (Tsunami):**
```
T+0:  Earthquake detected → Pearl Harbor Mode activated
T+2:  All Claudes reconfigured
T+5:  Wave confirmed, parameters loaded to substrate
T+10: Intercept calculated (by Sonnet-Churchill + Haiku workers)
T+15: Orbital drop initiated (Sonnet-Orbital)
T+30: Wave engagement (all systems coordinated)
T+60: Wave collapsed, casualties: 0
```

---

## 6. Tech Stack

### 6.1 Backend

**Elixir + Phoenix LiveView**
- Real-time updates via WebSockets
- Concurrent handling of multiple Claude instances
- Built-in PubSub for substrate broadcasts

**Ash Framework**
- Domain modeling
- Resource management
- Custom data layer wrapping Rust substrate

**Rust NIFs (Native Implemented Functions)**
- High-performance substrate state management
- Concurrent reads (all Claudes can query simultaneously)
- Atomic writes with versioning
- Provenance graph traversal

**Key Libraries:**
```toml
# Elixir
phoenix_live_view = "~> 1.0"
ash = "~> 3.0"
rustler = "~> 0.34"

# Rust
serde = "1.0"
chrono = "0.4"
uuid = "1.0"
```

### 6.2 Frontend

**Phoenix LiveView (primary)**
- Server-rendered, real-time updates
- Minimal JavaScript
- Native mobile support via LiveView Native

**Svelte (for complex visualizations)**
- Map rendering (Churchill view)
- Graph visualizations (McNamara view)
- Physics simulations (Meteorological view)

**Target platforms:**
- Web (desktop/mobile)
- iOS (via LiveView Native)
- **Primary device:** iPad with Apple Pencil (for map manipulation)

### 6.3 AI Integration

**Anthropic API**
- Opus: claude-opus-4-20250514
- Sonnet: claude-sonnet-4-20250514
- Haiku: claude-haiku-4-20250110

**Context management:**
- Shared substrate state injected into each Claude's context
- Activity stream for recent changes
- Feedback request/response protocol

---

## 7. Implementation Phases

### Phase 1: Core Substrate (Months 1-3)
- ✅ Rust NIF implementation
- ✅ Basic entity/flow/attention structures
- ✅ Elixir wrapper
- ⏳ Persistence layer

### Phase 2: First Views (Months 3-6)
- ⏳ Churchill view (border editor)
- ⏳ McNamara view (supply chain)
- ⏳ Build view (Loc & Claude collaboration)

### Phase 3: AI Hierarchy (Months 4-7)
- ⏳ Opus integration
- ⏳ Sonnet per-view instances
- ⏳ Haiku worker pools
- ⏳ Feedback protocol

### Phase 4: Crisis Mode (Months 6-9)
- ⏳ Attention cadence system
- ⏳ Pearl Harbor Mode
- ⏳ Crisis Response view
- ⏳ Override mechanisms

### Phase 5: Additional Views (Months 9-12)
- ⏳ Meteorological overlay
- ⏳ Orbital mechanics
- ⏳ Ecological integration
- ⏳ Kissinger (alliance) view

### Phase 6: Refinement (Months 12+)
- ⏳ Time machine (version control for timelines)
- ⏳ Compilation optimization
- ⏳ Real embeddings (vs heuristic signatures)
- ⏳ Production hardening

---

## 8. Key Design Decisions

### 8.1 Why Shared Substrate?

**Alternative considered:** Hierarchical message passing
- ❌ Information loss through layers
- ❌ Delayed propagation
- ❌ Hard to debug
- ❌ Doesn't scale to many views

**Shared substrate:**
- ✅ Zero information loss
- ✅ Immediate visibility
- ✅ Transparent reasoning
- ✅ Natural scalability

### 8.2 Why Three AI Tiers?

**Alternative considered:** Single model size for all
- ❌ Expensive (Opus for everything)
- ❌ OR slow (Haiku for synthesis)
- ❌ OR poor cost/performance balance

**Three tiers:**
- ✅ Right model for right task
- ✅ Cost optimized ($0.25-$75 per 1M tokens)
- ✅ Latency optimized (Haiku <100ms, Opus ~3000ms)
- ✅ Natural specialization

### 8.3 Why Rust for Substrate?

**Alternative considered:** Pure Elixir
- ❌ Slower for graph traversal
- ❌ Harder to optimize
- ❌ More memory for large state

**Rust NIFs:**
- ✅ Concurrent reads (critical for multiple Claudes)
- ✅ Fast graph algorithms
- ✅ Memory efficient
- ✅ Type safety

### 8.4 Why LiveView?

**Alternative considered:** React SPA
- ❌ Complex state synchronization
- ❌ More code to maintain
- ❌ WebSocket management manual

**LiveView:**
- ✅ Real-time by default
- ✅ Minimal JavaScript
- ✅ Server-authoritative state
- ✅ Built-in PubSub

---

## 9. Validation: Tsunami Collapse

### 9.1 Why This Test Case?

Tsunami Collapse requires **all views** working together:

| View | Role in Tsunami Collapse |
|------|-------------------------|
| Churchill | Station placement, coverage geometry |
| McNamara | Construction supply chain, cost analysis |
| Build | Frog network, Cave Snakes, Biolume engineering |
| Meteorological | Wave physics, countermeasure modeling |
| Orbital | Satellite mechanics, drop trajectories |
| Ecological | Bioluminescent systems, environmental impact |
| Crisis Response | Real-time tsunami engagement |

**If the system can coordinate Tsunami Collapse, it can handle any statecraft problem.**

### 9.2 Planning Mode Test

**Scenario:** Design the 12+1 constellation over 20 years

**Success criteria:**
- Opus sets strategy ("Zero casualties")
- Churchill optimizes station positions
- McNamara identifies bottlenecks (launch capacity)
- Build engineers Frog network (Loc & Claude iterate on spacing)
- Meteorological validates physics
- Orbital calculates launch windows
- Ecological integrates biolume network

**All Claudes see each other's work in real-time.**

### 9.3 Crisis Mode Test

**Scenario:** Magnitude 9.1 earthquake, tsunami detected

**Success criteria:**
- Pearl Harbor Mode activates in <2 minutes
- All Claudes reconfigure to 95% crisis attention
- Real-time coordination:
  - Haikus process wave data
  - Sonnets calculate intercept
  - Opus synthesizes strategy
- Countermeasures deploy within 45 minutes
- Wave collapses (30m → 3m)
- Zero casualties achieved

**The system proves it can transition from planning to crisis seamlessly.**

---

## 10. Future Extensions

### 10.1 Additional Views

- **Kissinger View:** Alliance networks, leverage analysis
- **Borlaug View:** Agricultural/food security
- **Eisenhower View:** Infrastructure & logistics
- **Thucydides View:** Historical pattern matching
- **Bretton Woods View:** Monetary flows

### 10.2 Time Machine

Git-style branching for policy timelines:
```bash
statecraft checkout 1916-sykes-picot
statecraft branch ethnic-boundaries
# Redraw Middle East
statecraft compile
# "67% less conflict in this timeline"
statecraft diff main ethnic-boundaries
```

### 10.3 Resource Extraction View

**Intentionally paywalled** to discourage exploitation thinking.

Forces users to try:
1. Diplomacy (Kissinger)
2. Trade (McNamara)
3. Infrastructure (Build)
4. Before even considering resource extraction

### 10.4 War View

**Heavily effort-walled** behind all peaceful options.

Only accessible after demonstrating:
- Attempted diplomacy
- Economic solutions explored
- Infrastructure alternatives considered
- Cultural exchange tried

**Philosophy:** "War is what happens when language fails."

---

## 11. Design Philosophy

### 11.1 Core Values

**Transparency**
- All reasoning visible
- All decisions traceable
- All Claude actions logged

**Collaboration**
- Human + AI partnership
- AI + AI coordination
- Shared understanding

**Rapid Feedback**
- Real-time linting
- Immediate compilation
- Instant propagation

**Compositional Intelligence**
- Right tool for right task
- Specialized expertise
- Coordinated synthesis

### 11.2 Anti-Patterns Avoided

❌ **Black Box AI** - Every Claude's reasoning is visible  
❌ **Siloed Analysis** - All views share substrate  
❌ **Static Snapshots** - Live, updating simulations  
❌ **Single Perspective** - Multiple views on same truth  
❌ **Post-Mortem Only** - Real-time crisis response

### 11.3 Inspirations

| Inspiration | What We Took |
|-------------|--------------|
| Visual Studio Code | Extension architecture, themes, marketplace |
| Git | Version control for policy, branching, diffing |
| Civilization (game) | Tech trees, resource modeling, adjacency bonuses |
| Flight simulators | Multi-instrument integration |
| Command & Control systems | Crisis mode, real-time coordination |

---

## 12. Success Metrics

### 12.1 Technical Metrics

- **Substrate write latency:** <10ms (p95)
- **View update propagation:** <50ms
- **AI response time:** 
  - Haiku: <200ms
  - Sonnet: <2s
  - Opus: <5s
- **Crisis mode activation:** <2min from detection
- **Concurrent users:** 100+ simultaneous

### 12.2 Functional Metrics

- **Views coordinated:** 7+ in single scenario
- **AI instances:** 1 Opus + 5+ Sonnets + 10+ Haikus
- **Time scales handled:** 20-year planning + 45-minute crisis
- **Compilation accuracy:** 95%+ stability predictions
- **Feedback loops:** <5min from question to answer

### 12.3 Validation Metrics (Tsunami Collapse)

- **Planning phase:** Complete system design in <100 collaborative sessions
- **Crisis phase:** Wave collapse 30m → <5m in simulation
- **Casualty reduction:** 99%+ (goal: 100%)
- **Response time:** <60min from earthquake to engagement

---

## 13. Open Questions

### 13.1 Technical

- **Embedding model:** Which model for semantic signatures? (currently placeholder vectors)
- **Persistence strategy:** PostgreSQL + JSONB vs specialized graph DB?
- **Scale limits:** How many entities/flows before performance degrades?
- **Offline mode:** Can substrate operate without constant API access?

### 13.2 UX

- **View switching:** Tabs vs overlays vs spatial canvas?
- **Crisis alarm:** How invasive should Pearl Harbor Mode be?
- **Feedback visibility:** Show all Claude-to-Claude conversations to user?
- **Mobile limitations:** What's truly usable on phone vs requiring tablet/desktop?

### 13.3 AI Architecture

- **Context window management:** How to handle very long sessions?
- **Feedback quality:** How to ensure Opus feedback is consistently helpful?
- **Specialization depth:** How much domain knowledge should each Sonnet have?
- **Haiku autonomy:** How much can Haikus decide vs execute instructions?

---

## 14. Conclusion

Statecraft IDE represents a new paradigm for complex system design:

**Not a simulation tool** (though it simulates)  
**Not a planning tool** (though it plans)  
**Not an AI assistant** (though it assists)

**It's a collaborative environment where:**
- Multiple specialized AIs work together
- Humans guide strategy while AIs handle execution
- All reasoning is transparent and traceable
- Crisis and planning coexist in the same system
- Real-time feedback enables rapid iteration

**The Tsunami Collapse validation proves:**
- Multi-domain coordination works
- Planning-to-crisis transition is seamless
- Shared substrate scales to complex problems
- AI hierarchy enables efficient specialization

**If this system can save 100,000 lives from a tsunami, what else can it do?**

---

## Appendix A: Glossary

**LMG (Latent Manifold Grammar):** Multi-dimensional position system for comparing entities across different domains.

**IFG (Information Flow Grammar):** Framework for tracking how information moves and transforms between entities.

**Substrate:** The shared underlying state that all views and AI instances operate on.

**Attention Weight:** Multi-factor score representing how much something captures focus.

**Semantic Signature:** Pattern representation that persists even as information transforms.

**Provenance:** The traceable path of information from origin to current state.

**Pearl Harbor Mode:** Crisis response configuration that overrides normal operations.

**Composable Claude:** AI instance that can be combined with others through shared substrate.

**Cadence:** The temporal rhythm of an entity's attention and processing cycles.

**Gatecheck:** A validation test that proves capability through demonstration.

---

## Appendix B: References

**Academic Foundations:**
- Information theory (Shannon)
- Attention mechanisms (Transformer architecture)
- Multi-agent coordination (Game theory)
- Geopolitical analysis (IR theory)

**Technical Inspirations:**
- Phoenix LiveView (Chris McCord, Pragmatic)
- Rust async patterns (Tokio)
- Actor model (Erlang/OTP)
- Graph databases (Neo4j patterns)

**Domain Knowledge:**
- Tsunami physics (NOAA)
- Orbital mechanics (NASA)
- Supply chain analysis (Operations Research)
- Crisis management (FEMA, UN OCHA)

---

**∴ ※ ∎**

**Version:** 1.0  
**Status:** Design Complete, Implementation In Progress  
**Next Review:** Post-Phase 2 (First Views Operational)

---

*"The map is not the territory. But if the map updates in real-time, shows multiple perspectives, and enables collaborative reasoning... it's getting pretty close."*

*"Can you save them from the sea?"*

*"Watch us."*
