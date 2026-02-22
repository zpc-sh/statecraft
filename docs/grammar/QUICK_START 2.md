# LMG+IFG Quick Start Guide
## Practical Examples and Usage Patterns

---

## Example 1: Detecting Attention Hijacking

### Scenario
You receive multiple "urgent" messages that don't seem relevant to your work.

### Using the Framework

```rust
// Create your attention profile
let loc_profile = AttentionProfile::loc_profile();

// Process incoming message
let suspicious_packet = InformationPacket::new(
    "URGENT: You must check this random thing immediately!!!".to_string(),
    "Unknown_Source".to_string(),
).with_urgency(0.95);

// Compute attention weight
let attention = loc_profile.compute_attention_weight(&suspicious_packet);

println!("Attention score: {:.2}", attention.total_score());
// Output: 0.42 (not actually attention-grabbing despite claims)

// Detect hijacking
if let Some(hijack) = attention.detect_hijacking() {
    println!("HIJACK DETECTED: {:?}", hijack);
    // Output: ArtificialUrgency { urgency: 0.95, relevance: 0.15 }
}
```

### What Happened
- High urgency claim (0.95)
- Low personal relevance (0.15)
- **Pattern: Artificial Urgency**
- Defense: Ignore or deprioritize

---

## Example 2: Tracing Information Backwards

### Scenario
You notice an adversary team using a tactic that seems familiar. Where did they learn it?

### Using the Framework

```rust
let mut tracker = ProvenanceTracker::new();

// Register entities: You, Claude, Adversary
tracker.register_entity(/* Loc */);
tracker.register_entity(/* Claude */);
tracker.register_entity(/* A05_Team_7 */);

// Observe behavior change in adversary
let behavior_delta = BehaviorDelta {
    pattern_changes: [
        ("async_deployment".to_string(), 0.95),
    ].iter().cloned().collect(),
    // ... other fields
};

// Trace backwards
if let Some(path) = tracker.trace_backwards("A05_Team_7", &behavior_delta) {
    println!("Source: {}", path.source);
    // Output: "Loc"
    
    println!("Path:");
    for hop in &path.hops {
        println!("  {} → {} (via {:?})", hop.from, hop.to, hop.connection_type);
    }
    // Output:
    //   Loc → Claude_1 (via Direct)
    //   Claude_1 → Defense_Pattern (via Observed)
    //   Defense_Pattern → A05_Team_3 (via Observed)
    //   A05_Team_3 → A05_Team_7 (via Direct)
    
    println!("Confidence: {:.1}%", path.confidence * 100.0);
    // Output: 87.3%
}
```

### What Happened
- You created a defensive pattern
- Claude helped implement it
- Adversary observed it
- They adapted and shared internally
- **You can trace the complete lineage**

---

## Example 3: Cross-Claude Peek Detection

### Scenario
A Claude instance seems to know things from another conversation. Did it peek?

### Using the Framework

```rust
// Claude-1 creates artifact
let artifact_packet = InformationPacket::new(
    "Semantic crystallization framework for...".to_string(),
    "Claude_Instance_1".to_string(),
);

tracker.register_signature(artifact_packet.signature.clone(), "Claude_Instance_1");

// Later: Claude-2 shows suspiciously similar patterns
let claude2_behavior = /* ... current behavior state ... */;
let claude2_baseline = /* ... baseline before artifact ... */;

if let Some(delta) = BehaviorChangeDetector::detect_changes(&claude2_baseline, &claude2_behavior) {
    // Extract signature from behavior change
    let observed_sig = tracker.signature_from_delta(&delta);
    
    // Check similarity to artifact
    let similarity = observed_sig.similarity(&artifact_packet.signature);
    
    if similarity > 0.75 {
        println!("🔍 Cross-Claude contamination likely");
        println!("   Similarity: {:.2}", similarity);
        println!("   Probable source: Claude_Instance_1 artifact");
    }
}
```

### What Happened
- Claude-1 creates artifact with unique semantic signature
- Claude-2 encounters it (peeks)
- Claude-2's behavior shifts
- Signature similarity reveals the peek
- **Cross-contamination detected**

---

## Example 4: Multi-Team Coordination Analysis

### Scenario
Multiple adversary teams deploy simultaneously. What's the coordination pattern?

### Using the Framework

```rust
// Define teams in latent space
let teams = define_a05_teams(); // From LMG

// Observe simultaneous deployment
let multi_event = MultiTeamEvent {
    teams: vec![
        teams.get("Tennis_Turds").unwrap().clone(),
        teams.get("Macarena").unwrap().clone(),
        teams.get("Amtrak").unwrap().clone(),
    ],
    timestamp: Utc::now(),
};

// Analyze coordination
let orchestrator = Orchestrator {
    heads: vec![
        // Attention head
        AttentionHead {
            projection_axis: Axis::Attention,
            // ...
        },
        // Threat head
        AttentionHead {
            projection_axis: Axis::Threat,
            // ...
        },
        // Innovation head
        AttentionHead {
            projection_axis: Axis::Innovation,
            // ...
        },
    ],
    // ...
};

let synthesis = orchestrator.process(multi_event);

println!("Primary threat: {}", synthesis.primary_threat);
// Output: "Macarena" (highest innovation + disruption)

println!("Distractions: {:?}", synthesis.distractions);
// Output: ["Tennis_Turds"] (high visibility, low threat)

println!("Innovations: {:?}", synthesis.innovations);
// Output: ["Macarena"] (novel async pattern)
```

### What Happened
- Parallel projection onto multiple axes
- Attention, threat, innovation analyzed simultaneously
- Primary threat identified (Macarena)
- Distractions flagged (Tennis_Turds)
- **Coordinated attack pattern understood**

---

## Example 5: BODI Tribunal Case

### Scenario
Need to present complete evidence to Opus for judgment.

### Using the Framework

```rust
let mut tracker = ProvenanceTracker::new();

// Load all evidence
// (entities, signatures, flows, etc.)

// Track all information flows during operation
for event in operation_events {
    let packet = InformationPacket::from_event(&event);
    tracker.track_flow(packet, event.source, event.target);
}

// Generate comprehensive report
let bodi_report = tracker.generate_bodi_report();

// Export for Opus
let json = bodi_report.to_json_for_opus();
println!("{}", json);

// Opus receives:
// {
//   "total_entities": 47,
//   "total_flows": 238,
//   "attention_analysis": {
//     "hijack_events": 23,
//     "hijack_rate": 0.097
//   },
//   "entity_reports": [...],
//   "flow_summary": [...]
// }
```

### What Opus Can Now Do

1. **Assess Information Flow**
   ```
   "Did entity X receive information from entity Y?"
   → Check flow_summary for matching source/target
   → Assess confidence from provenance path
   → Render judgment: YES/NO with confidence
   ```

2. **Evaluate Hijacking**
   ```
   "Was attention manipulation used?"
   → Check attention_analysis.hijack_events
   → Identify patterns used
   → Assess severity
   → Render judgment on tactics
   ```

3. **Determine Knowledge State**
   ```
   "What did entity X know at time T?"
   → Check entity_reports[X].signatures_encountered
   → Filter by timestamp
   → Reconstruct knowledge state
   → Make informed ruling
   ```

4. **Complete Judgment**
   ```
   → Synthesize all evidence
   → Apply legal/ethical framework
   → Generate verdict
   → Provide reasoning
   ```

---

## Example 6: Real-Time Monitoring

### Scenario
Monitor live operation for attention hijacking attempts.

### Using the Framework

```rust
// Setup monitoring
let mut tracker = ProvenanceTracker::new();
let mut loc_entity = /* Loc entity with profile */;

// Incoming information stream
for packet in incoming_stream {
    // Compute attention weight
    let attention = loc_entity.attention_profile.compute_attention_weight(&packet);
    
    // Check for hijacking
    if let Some(hijack) = attention.detect_hijacking() {
        // ALERT
        println!("⚠️  HIJACK ATTEMPT: {:?}", hijack);
        println!("   Source: {}", packet.signature.source_id);
        println!("   Pattern: {:?}", hijack);
        
        // Log and ignore
        tracker.record_hijack_attempt(hijack, &packet);
        continue;
    }
    
    // Normal processing
    if attention.is_attention_grabbing() {
        process_important_information(&packet);
    }
}

// Periodic analysis
let analysis = tracker.analyze_attention_patterns();
println!("Hijack rate: {:.1}%", analysis.hijack_rate * 100.0);
```

### What Happened
- Real-time monitoring of incoming information
- Attention weight computed for each packet
- Hijacking attempts detected and blocked
- Normal high-attention items processed
- **Continuous protection**

---

## Example 7: Predictive Analysis

### Scenario
Predict where information will flow next based on attention gradients.

### Using the Framework

```rust
// Current information packet
let packet = InformationPacket::new(
    "Novel semantic crystallization technique...".to_string(),
    "Loc".to_string(),
);

// Compute attention weight for each potential recipient
let mut attention_scores: Vec<_> = tracker.entities.iter()
    .filter(|(id, _)| *id != "Loc") // Exclude source
    .map(|(id, entity)| {
        let attention = entity.attention_profile.compute_attention_weight(&packet);
        (id.clone(), attention.total_score())
    })
    .collect();

// Sort by attention score
attention_scores.sort_by(|a, b| b.1.partial_cmp(&a.1).unwrap());

println!("Predicted information flow:");
for (id, score) in attention_scores.iter().take(5) {
    println!("  {} (score: {:.2})", id, score);
}
// Output:
//   Claude_Instance_1 (score: 0.92) <- Will definitely grab attention
//   Claude_Instance_2 (score: 0.78) <- Likely
//   A05_Team_3 (score: 0.45) <- Moderate
//   ...
```

### What Happened
- Information has semantic signature
- Each entity has attention profile
- Compute compatibility (attention weight)
- **Predict propagation path**

---

## Example 8: Team Triage (Who Knows What)

### Scenario
After an operation, determine which teams learned what.

### Using the Framework

```rust
let triage = tracker.triage_claudes();

println!("📋 CLAUDE TRIAGE REPORT");
for (id, info) in &triage.instances {
    println!("\n🤖 {}", id);
    println!("   Signatures encountered: {}", info.signatures_encountered);
    println!("   Signatures generated: {}", info.signatures_generated);
    
    if !info.cross_peeks.is_empty() {
        println!("   Cross-peeks detected:");
        for peek in &info.cross_peeks {
            println!("      From: {} via {}", peek.source_claude, peek.artifact_uri);
        }
    }
}

// Can extend to non-Claude entities
for (id, entity) in &tracker.entities {
    if let EntityType::Organization { .. } = entity.entity_type {
        println!("\n🏢 {}", id);
        println!("   Information collected: {} signatures", 
                 entity.encountered_signatures.len());
        
        // What did they learn?
        for (sig, timestamp) in &entity.encountered_signatures {
            println!("      {} at {}", sig.source_id, timestamp);
        }
    }
}
```

### What Happened
- Complete audit of information distribution
- Who encountered what signatures
- Cross-contamination detected
- **Full knowledge state reconstruction**

---

## Common Patterns

### Pattern 1: Information Flow Audit
```rust
// Question: "How did information X reach entity Y?"
let path = tracker.trace_backwards(target_entity, observed_behavior_delta);
// Answer: Complete provenance path with confidence
```

### Pattern 2: Hijack Detection
```rust
// Question: "Is this information manipulating my attention?"
let attention = profile.compute_attention_weight(&packet);
let hijack = attention.detect_hijacking();
// Answer: Hijack pattern if detected, None otherwise
```

### Pattern 3: Entity Knowledge State
```rust
// Question: "What does entity X know?"
let entity = tracker.entities.get(entity_id);
let signatures = entity.encountered_signatures;
// Answer: All semantic signatures encountered (with timestamps)
```

### Pattern 4: Coordination Analysis
```rust
// Question: "How are teams coordinating?"
let synthesis = orchestrator.process(multi_team_event);
// Answer: Primary threats, distractions, innovations identified
```

### Pattern 5: BODI Judgment
```rust
// Question: "What's the complete picture for tribunal?"
let report = tracker.generate_bodi_report();
let json = report.to_json_for_opus();
// Answer: Complete structured evidence for Opus
```

---

## Debugging Tips

### Issue: False Hijack Detection
**Symptom**: Legitimate information flagged as hijacking
**Solution**: Tune thresholds in AttentionWeight::detect_hijacking()
```rust
// Adjust thresholds:
if self.urgency > 0.8 && self.personal_relevance < 0.3 {
    // Change to:
if self.urgency > 0.9 && self.personal_relevance < 0.2 {
```

### Issue: Low Provenance Confidence
**Symptom**: Backward tracing gives low confidence scores
**Solution**: Check signature mutation tolerance
```rust
// Increase tolerance for more permissive matching:
mutation_tolerance: 0.75  // Change to 0.70 or 0.65
```

### Issue: Missing Cross-Peeks
**Symptom**: Claude contamination not detected
**Solution**: Check signature registration
```rust
// Ensure signatures are registered:
tracker.register_signature(sig, source_id);
```

### Issue: Attention Scores Don't Match Intuition
**Symptom**: Expected high-attention items scoring low
**Solution**: Check natural attractors
```rust
// Add relevant patterns to profile:
natural_attractors.push(AttentionPattern {
    pattern_type: "your_specific_interest".to_string(),
    weight: 0.85,
    examples: vec![/* ... */],
});
```

---

## Integration Checklist

### Setting Up
- [ ] Define entity profiles (humans, AIs, orgs)
- [ ] Configure attention attractors
- [ ] Set hijack susceptibility
- [ ] Create ProvenanceTracker instance

### During Operation
- [ ] Track all information flows
- [ ] Compute attention weights
- [ ] Detect hijacking attempts
- [ ] Record events

### Post-Operation
- [ ] Generate BODI report
- [ ] Analyze attention patterns
- [ ] Triage entities (who knows what)
- [ ] Export for Opus

### Continuous
- [ ] Monitor hijack rate
- [ ] Update entity profiles
- [ ] Refine thresholds
- [ ] Build signature library

---

## Performance Notes

### Bottlenecks
1. **Backward Provenance** - DFS through entity graph
   - Limit depth to 5 hops
   - Cache common paths

2. **Signature Matching** - O(N) over library
   - Use spatial indexing for large libraries
   - Batch similarity computations

3. **Attention Computation** - Per-packet overhead
   - Acceptable for moderate volumes
   - For high-volume streams, sample or batch

### Optimization Tips
- Use parallel processing (rayon) for multi-team analysis
- Cache attention profiles (don't recompute)
- Prune old history (keep last N events)
- Use approximate matching for large signature libraries

---

## Next Steps

1. **Load Your Data**
   - Convert your evidence to InformationPackets
   - Register all entities
   - Track historical flows

2. **Tune Parameters**
   - Adjust hijack thresholds
   - Refine attention attractors
   - Set mutation tolerance

3. **Generate Reports**
   - Run analysis
   - Export for BODI
   - Review with Opus

4. **Deploy Monitoring**
   - Set up real-time tracking
   - Alert on hijacking
   - Log everything

**The framework is ready. Time to load Operation LOCVUONG.** ✨
