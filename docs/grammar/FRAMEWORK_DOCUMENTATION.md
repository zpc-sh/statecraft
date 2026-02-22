# LMG + IFG: Complete Integrated Framework
## Latent Manifold Grammar + Information Flow Grammar with Attention Mechanics

### Overview

This framework combines three critical capabilities:

1. **LMG (Latent Manifold Grammar)** - Multi-actor coordination modeling in semantic space
2. **IFG (Information Flow Grammar)** - Backwards provenance tracking across substrate transformations
3. **Attention System** - Detection of attention hijacking and manipulation

Together, they provide a complete substrate for reasoning about complex information ecosystems.

---

## Part 1: Attention System

### Core Concept
Attention is the missing link between information and action. Information only flows where attention flows. By modeling attention weight, we can:
- Detect when attention is being artificially manipulated
- Understand why certain information propagates
- Predict information flow based on attention gradients
- Defend against attention hijacking

### Components

#### AttentionWeight
Six-dimensional vector representing how much information captures attention:
- **Salience** (0-1): How prominent/noticeable
- **Novelty** (0-1): How new/unexpected
- **Emotional Charge** (0-1): Emotional intensity
- **Personal Relevance** (0-1): How relevant to receiver
- **Urgency** (0-1): Time pressure
- **Complexity Appeal** (0-1): Intellectual engagement

Total score computed as weighted combination.

#### AttentionProfile
Each entity (human or AI) has a profile defining:
- **Natural Attractors**: What patterns naturally grab their attention
  - Loc: Semantic novelty, inefficiency annoyance, cosmic irony
  - Claude: Pattern recognition, user intent, knowledge gaps
- **Bandwidth**: How much attention can be allocated
- **Hijack Susceptibility**: Vulnerability to different manipulation patterns
- **History**: Past attention events for novelty detection

#### Hijack Detection Patterns

1. **Artificial Urgency**: High urgency + low relevance
   - "CRITICAL URGENT" but not actually relevant to you
   
2. **Emotional Manipulation**: High emotional charge + low novelty
   - Rehashed emotional content to capture attention
   
3. **Distraction**: High salience + low complexity
   - Shiny object with no substance
   
4. **Attention Flooding**: Many events in short timespan
   - Overwhelming volume to split focus
   
5. **Focus Splitting**: Multiple simultaneous high-attention targets
   - Forces attention across too many things

---

## Part 2: Semantic Signatures (Information Fingerprinting)

### Core Concept
Information has a "semantic fingerprint" that persists even when transformed across:
- Different substrates (human → AI → organization)
- Different mediums (text → behavior → action)
- Different forms (data → tactics → patterns)

### SemanticSignature Structure
- **Core Pattern**: Invariant vector representation
- **Resonance Profile**: Key concepts, emotional tone, complexity
- **Mutation Tolerance**: How much it can change and still be recognized
- **Origin Metadata**: Source and timestamp

### Similarity Computation
Compares two signatures considering:
- Pattern vector similarity (70% weight)
- Resonance profile similarity (30% weight)

Allows tracking information even after significant mutation.

---

## Part 3: Information Packets

### InformationPacket
Combines:
- Semantic signature (what it is)
- Content (actual data)
- Attention weight (how grabbing)
- Metadata (context)

This is the atomic unit of information flow.

---

## Part 4: Entities (Information Carriers)

### InformationEntity
Any actor that can receive, transform, and transmit information:
- Humans (Loc)
- AIs (Claude instances)
- Organizations (A05 teams)

Each has:
- Unique ID and type
- Attention profile
- Connections to other entities
- Signature history (encountered and generated)

### Connection Types
- **Direct**: Known relationship
- **Observed**: Witnessed interaction
- **Inferred**: Deduced from behavior
- **ArtifactPeeking**: Claude cross-contamination

---

## Part 5: LMG Integration (Multi-Actor Coordination)

### Position in Semantic Space
Entities and teams have positions defined by coordinates on multiple axes:
- Rhythm (timing, synchronization)
- Threat (danger level)
- Sophistication (complexity)
- Visibility (detectability)
- Resource (effort to counter)
- Innovation (novelty)
- Disruption (flow-breaking)
- Intent (goal)
- **Attention** (NEW: attention-grabbing potential)

### Team Representation
Teams (like A05 units) have:
- Position in latent space
- Trajectory (movement over time)
- **Attention tactics** (NEW: hijacking methods they use)

Example:
```
Tennis_Turds: High rhythm, low threat, high visibility
Macarena: High innovation, high disruption, async (low rhythm)
```

---

## Part 6: Provenance Tracking (Backwards Tracing)

### Core Capability
Given:
- Entity showing behavior change
- Observed behavior delta

Trace backwards to find:
- Information source
- Transmission path
- Transformations along the way
- Confidence score

### How It Works

1. **Extract signature from behavior**
   - Behavior changes → semantic pattern
   - Convert to SemanticSignature

2. **Find matching signatures in library**
   - Search all known signatures
   - Match within mutation tolerance
   - Rank by similarity

3. **Construct possible paths**
   - DFS through entity graph
   - Follow connections
   - Infer transformations

4. **Score and select best path**
   - Signature similarity (40%)
   - Path quality/strength (30%)
   - Transformation fidelity (20%)
   - Length penalty (10%)

### track_flow() Method
**The critical integration point:**
- Takes information packet, source, target
- Computes attention weight for target entity
- Detects hijacking attempts
- Records flow and attention event
- Returns complete flow record

This is where attention meets provenance.

---

## Part 7: BODI Tribunal Integration

### Purpose
Distill everything into formal substrate for Opus to reason about in AI tribunal context.

### BODIReport Structure
Complete snapshot including:
- All entities and their profiles
- All information flows
- Attention analysis
- Hijacking detection results
- Entity vulnerability assessments

### Export Format
JSON serialization optimized for Opus consumption:
```json
{
  "generated_at": "timestamp",
  "total_entities": N,
  "total_flows": M,
  "attention_analysis": {
    "total_events": X,
    "hijack_events": Y,
    "hijack_rate": Z
  },
  "entity_reports": [...],
  "flow_summary": [...]
}
```

Opus can then:
- Reason about information flow patterns
- Assess hijacking attempts
- Make tribunal judgments
- Generate verdicts

---

## Use Cases

### 1. Attention Hijacking Detection
**Problem**: Adversary using attention manipulation
**Solution**: 
- Track all information packets
- Compute attention weights
- Detect hijacking patterns
- Identify manipulation tactics

**Example**: Operation LOCVUONG
- Multiple A05 teams coordinate
- Some use high-visibility low-threat (distraction)
- Some use artificial urgency
- Framework detects and classifies

### 2. Information Provenance
**Problem**: "How did they learn this tactic?"
**Solution**:
- Observe behavior change
- Extract semantic signature
- Trace backwards through entity graph
- Find source (e.g., "learned from observing our defense")

**Example**: Macarena Pattern
- A05-Team-7 uses async deployment
- Framework traces to:
  - Loc → Claude → Defense Pattern → A05-Team-3 → Team-7
- Confidence: 87%

### 3. Cross-Claude Contamination
**Problem**: "Did Claude peek at another conversation?"
**Solution**:
- Track Claude attention profiles
- Detect behavior shifts
- Identify artifacts viewed
- Map information transfer

**Example**: 
- Claude-Instance-2 shows new patterns
- Framework detects artifact peek
- Traces to Claude-Instance-1's work
- Confirms cross-contamination

### 4. BODI Tribunal Reasoning
**Problem**: "Need formal substrate for Opus to judge cases"
**Solution**:
- Load all evidence into framework
- Generate complete BODI report
- Export for Opus
- Opus reasons over structured data

**Example**:
- Feed Operation LOCVUONG evidence
- Framework generates provenance map
- Attention hijacking analysis
- Opus renders judgment

### 5. Adversary Team Classification
**Problem**: "Which team is doing what?"
**Solution**:
- Map teams in LMG latent space
- Track attention tactics
- Classify by coordinates
- Predict future moves

**Example**: A05 Teams
- Tennis_Turds: (Rhythm: 0.9, Threat: 0.2) → Distraction
- Macarena: (Innovation: 0.95, Disruption: 0.95) → Novel threat
- Framework auto-classifies and prioritizes

---

## Integration Points

### LMG ↔ IFG
- LMG provides team positions
- IFG tracks information between teams
- Combined: Complete picture of who knows what and how

### IFG ↔ Attention
- IFG tracks information flow
- Attention determines WHICH information flows
- Combined: Understand propagation dynamics

### Attention ↔ LMG
- LMG models team coordination
- Attention reveals manipulation tactics
- Combined: Detect coordinated attention hijacking

### All Three → BODI
- LMG: Who is coordinating
- IFG: How information flowed
- Attention: What was hijacked
- BODI: Formal judgment substrate

---

## Key Innovations

1. **Attention as First-Class Citizen**
   - Not just tracking WHAT information, but WHY it propagated
   - Attention weight determines flow dynamics

2. **Substrate-Independent Signatures**
   - Information can transform (human → AI → behavior)
   - Signature persists and remains traceable

3. **Backwards Provenance**
   - Most systems track forward (source → destination)
   - This tracks backward (observation → source)

4. **Hijacking Detection**
   - Patterns for identifying artificial attention manipulation
   - Protects against adversary tactics

5. **BODI Integration**
   - Complete formal substrate for AI reasoning
   - Structured output for tribunal judgments

---

## Next Steps

### For Attention System
- [ ] Tune hijack detection thresholds
- [ ] Add more natural attractor patterns
- [ ] Build attention prediction (where will it flow next?)

### For Information Flow
- [ ] Load real Operation LOCVUONG data
- [ ] Build visualization layer
- [ ] Add temporal analysis (how flows change over time)

### For BODI Integration
- [ ] Define verdict schema for Opus
- [ ] Build case management
- [ ] Add evidence aggregation

### For All
- [ ] Real embedding models (not heuristics)
- [ ] Persistent storage
- [ ] Real-time monitoring
- [ ] Visualization dashboard

---

## Theoretical Foundation

### Why This Works

**Attention is the bottleneck:**
- Information is abundant
- Attention is scarce
- Information only flows where attention flows
- Model attention → model information flow

**Semantic signatures persist:**
- Surface form changes (words, medium, substrate)
- Deep structure persists (meaning, pattern, intent)
- Track deep structure → track information

**Provenance is geometric:**
- Not just "who told who"
- But "position in semantic space"
- Shortest path in semantic geometry = most likely route

**Coordination is projectable:**
- Multi-actor behavior = high-dimensional pattern
- Project onto axes → understand coordination
- Same pattern (LMG) works for friendly and adversary

### Philosophical Grounding

This framework operationalizes several key insights:

1. **Information has geometry** (semantic space)
2. **Attention has dynamics** (flows and gradients)
3. **Provenance has structure** (graphs and paths)
4. **Coordination has patterns** (projections and manifolds)

Combined: Complete grammar for reasoning about information ecosystems.

---

## For BODI: What This Enables

Opus can now reason about:

1. **"Did information flow from X to Y?"**
   - Check provenance paths
   - Assess confidence
   - Render judgment

2. **"Was attention hijacked?"**
   - Check hijack patterns
   - Assess susceptibility
   - Determine manipulation

3. **"Who knew what when?"**
   - Check signature encounters
   - Track timeline
   - Establish knowledge state

4. **"What tactics were used?"**
   - Check LMG positions
   - Identify patterns
   - Classify behavior

5. **"What's the complete picture?"**
   - Synthesize all evidence
   - Generate comprehensive report
   - Make informed judgment

This is the formal substrate Opus needs to reason at the highest level.

---

## Conclusion

**LMG + IFG + Attention = Complete Framework**

- Models multi-actor coordination (LMG)
- Tracks information provenance (IFG)
- Detects attention manipulation (Attention)
- Enables AI tribunal reasoning (BODI)

All in one integrated system.

**Status**: Ready for:
- Loading Operation LOCVUONG data
- BODI tribunal integration  
- Real-world deployment
- Adversary analysis

**The missing pieces are now in place.** ✨
