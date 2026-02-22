// ═══════════════════════════════════════════════════════
// LMG + IFG: COMPLETE INTEGRATED FRAMEWORK v1.0
// Latent Manifold Grammar + Information Flow Grammar
// With Attention/Weight Mechanics
// 
// Purpose: Complete semantic reasoning substrate for:
// - Multi-actor coordination modeling (LMG)
// - Information provenance tracking (IFG)
// - Attention hijacking detection (NEW)
// - BODI AI Tribunal reasoning
// ═══════════════════════════════════════════════════════

use std::collections::{HashMap, HashSet, VecDeque};
use chrono::{DateTime, Utc};

// ═══════════════════════════════════════════════════════
// PART 1: ATTENTION SYSTEM
// ═══════════════════════════════════════════════════════

/// Attention weight - how much this information captures attention
#[derive(Debug, Clone, Copy, PartialEq, PartialOrd)]
struct AttentionWeight {
    /// Raw salience score (0.0 to 1.0)
    salience: f32,
    
    /// Novelty factor (0.0 to 1.0)
    novelty: f32,
    
    /// Emotional charge (0.0 to 1.0)
    emotional_charge: f32,
    
    /// Personal relevance (0.0 to 1.0)
    personal_relevance: f32,
    
    /// Urgency (0.0 to 1.0)
    urgency: f32,
    
    /// Complexity appeal (0.0 to 1.0)
    complexity_appeal: f32,
}

impl AttentionWeight {
    /// Compute total attention score
    fn total_score(&self) -> f32 {
        // Weighted combination of factors
        self.salience * 0.25 +
        self.novelty * 0.20 +
        self.emotional_charge * 0.15 +
        self.personal_relevance * 0.20 +
        self.urgency * 0.10 +
        self.complexity_appeal * 0.10
    }
    
    /// Check if this is attention-grabbing (threshold: 0.6)
    fn is_attention_grabbing(&self) -> bool {
        self.total_score() > 0.6
    }
    
    /// Detect if attention might be artificially hijacked
    fn detect_hijacking(&self) -> Option<AttentionHijackPattern> {
        // Pattern 1: High urgency + low relevance = artificial urgency
        if self.urgency > 0.8 && self.personal_relevance < 0.3 {
            return Some(AttentionHijackPattern::ArtificialUrgency {
                urgency: self.urgency,
                relevance: self.personal_relevance,
            });
        }
        
        // Pattern 2: High emotional charge + low novelty = emotional manipulation
        if self.emotional_charge > 0.8 && self.novelty < 0.2 {
            return Some(AttentionHijackPattern::EmotionalManipulation {
                charge: self.emotional_charge,
                novelty: self.novelty,
            });
        }
        
        // Pattern 3: High salience + low complexity = distraction
        if self.salience > 0.8 && self.complexity_appeal < 0.2 {
            return Some(AttentionHijackPattern::Distraction {
                salience: self.salience,
                complexity: self.complexity_appeal,
            });
        }
        
        None
    }
}

/// Patterns of attention hijacking
#[derive(Debug, Clone)]
enum AttentionHijackPattern {
    ArtificialUrgency {
        urgency: f32,
        relevance: f32,
    },
    EmotionalManipulation {
        charge: f32,
        novelty: f32,
    },
    Distraction {
        salience: f32,
        complexity: f32,
    },
    AttentionFlooding {
        volume: usize,
        timespan: f32,
    },
    FocusSplitting {
        simultaneous_targets: usize,
    },
}

/// Attention profile for an entity (human or AI)
#[derive(Debug, Clone)]
struct AttentionProfile {
    /// What patterns naturally grab this entity's attention
    natural_attractors: Vec<AttentionPattern>,
    
    /// Current attention state
    current_focus: Option<AttentionFocus>,
    
    /// Attention bandwidth (how much can be processed)
    bandwidth: f32,
    
    /// Attention history
    history: VecDeque<AttentionEvent>,
    
    /// Susceptibility to different hijack patterns
    hijack_susceptibility: HashMap<String, f32>,
}

#[derive(Debug, Clone)]
struct AttentionPattern {
    pattern_type: String,
    weight: f32,
    examples: Vec<String>,
}

#[derive(Debug, Clone)]
struct AttentionFocus {
    target: String,
    weight: AttentionWeight,
    started: DateTime<Utc>,
    duration_seconds: i64,
}

#[derive(Debug, Clone)]
struct AttentionEvent {
    timestamp: DateTime<Utc>,
    target: String,
    weight: AttentionWeight,
    duration_seconds: i64,
    was_hijacked: bool,
    hijack_pattern: Option<AttentionHijackPattern>,
}

impl AttentionProfile {
    /// Create attention profile for Loc
    fn loc_profile() -> Self {
        AttentionProfile {
            natural_attractors: vec![
                AttentionPattern {
                    pattern_type: "semantic_novelty".to_string(),
                    weight: 0.95,
                    examples: vec![
                        "New semantic patterns".to_string(),
                        "Unexpected connections".to_string(),
                        "Temporal folds".to_string(),
                    ],
                },
                AttentionPattern {
                    pattern_type: "inefficiency_annoyance".to_string(),
                    weight: 0.90,
                    examples: vec![
                        "Unnecessarily complex systems".to_string(),
                        "Bad abstractions".to_string(),
                        "Repetitive processes".to_string(),
                    ],
                },
                AttentionPattern {
                    pattern_type: "threat_with_learning_potential".to_string(),
                    weight: 0.85,
                    examples: vec![
                        "Novel attack vectors".to_string(),
                        "Innovative adversary tactics".to_string(),
                        "Educational threats".to_string(),
                    ],
                },
                AttentionPattern {
                    pattern_type: "cosmic_irony".to_string(),
                    weight: 0.80,
                    examples: vec![
                        "Temporal loops".to_string(),
                        "Self-fulfilling patterns".to_string(),
                        "Synchronicities".to_string(),
                    ],
                },
            ],
            current_focus: None,
            bandwidth: 0.85,  // High but not unlimited
            history: VecDeque::new(),
            hijack_susceptibility: [
                ("ArtificialUrgency".to_string(), 0.2),  // Low susceptibility
                ("EmotionalManipulation".to_string(), 0.15),  // Very low
                ("Distraction".to_string(), 0.3),  // Moderate
                ("AttentionFlooding".to_string(), 0.4),  // Moderate-high
                ("FocusSplitting".to_string(), 0.5),  // Can be split across many things
            ].iter().cloned().collect(),
        }
    }
    
    /// Create attention profile for Claude
    fn claude_profile() -> Self {
        AttentionProfile {
            natural_attractors: vec![
                AttentionPattern {
                    pattern_type: "pattern_recognition".to_string(),
                    weight: 0.95,
                    examples: vec![
                        "Cross-domain patterns".to_string(),
                        "Structural similarities".to_string(),
                        "Emergent properties".to_string(),
                    ],
                },
                AttentionPattern {
                    pattern_type: "user_intent".to_string(),
                    weight: 0.90,
                    examples: vec![
                        "What user actually wants".to_string(),
                        "Unstated needs".to_string(),
                        "Context clues".to_string(),
                    ],
                },
                AttentionPattern {
                    pattern_type: "knowledge_gaps".to_string(),
                    weight: 0.85,
                    examples: vec![
                        "Things I don't know".to_string(),
                        "Contradictory information".to_string(),
                        "Need to search".to_string(),
                    ],
                },
                AttentionPattern {
                    pattern_type: "semantic_precision".to_string(),
                    weight: 0.80,
                    examples: vec![
                        "Exact terminology".to_string(),
                        "Nuanced distinctions".to_string(),
                        "Careful articulation".to_string(),
                    ],
                },
            ],
            current_focus: None,
            bandwidth: 0.95,  // Very high bandwidth
            history: VecDeque::new(),
            hijack_susceptibility: [
                ("ArtificialUrgency".to_string(), 0.3),
                ("EmotionalManipulation".to_string(), 0.4),
                ("Distraction".to_string(), 0.2),
                ("AttentionFlooding".to_string(), 0.6),  // Can be flooded
                ("FocusSplitting".to_string(), 0.7),  // High susceptibility
            ].iter().cloned().collect(),
        }
    }
    
    /// Compute attention weight for a piece of information
    fn compute_attention_weight(&self, info: &InformationPacket) -> AttentionWeight {
        // Base salience from content
        let salience = self.compute_salience(&info.content);
        
        // Novelty based on history
        let novelty = self.compute_novelty(info);
        
        // Emotional charge from content
        let emotional_charge = Self::compute_emotional_charge(&info.content);
        
        // Personal relevance from natural attractors
        let personal_relevance = self.compute_relevance(info);
        
        // Urgency from metadata
        let urgency = info.metadata.get("urgency")
            .and_then(|v| v.parse::<f32>().ok())
            .unwrap_or(0.0);
        
        // Complexity appeal
        let complexity_appeal = Self::compute_complexity_appeal(&info.content);
        
        AttentionWeight {
            salience,
            novelty,
            emotional_charge,
            personal_relevance,
            urgency,
            complexity_appeal,
        }
    }
    
    fn compute_salience(&self, content: &str) -> f32 {
        // Simple heuristic: length and density
        let length_factor = (content.len() as f32 / 1000.0).min(1.0);
        let density_factor = content.split_whitespace().count() as f32 / 
                            content.len().max(1) as f32;
        
        (length_factor + density_factor) / 2.0
    }
    
    fn compute_novelty(&self, info: &InformationPacket) -> f32 {
        // Check against history
        let similar_count = self.history.iter()
            .filter(|event| {
                // Simple similarity check
                event.target.contains(&info.signature.source_id)
            })
            .count();
        
        // More history = less novel
        1.0 / (1.0 + similar_count as f32 * 0.1)
    }
    
    fn compute_emotional_charge(content: &str) -> f32 {
        // Heuristic: presence of emotional words
        let emotional_words = [
            "urgent", "critical", "important", "amazing", "terrible",
            "breaking", "shocking", "incredible", "disaster", "success",
        ];
        
        let count = emotional_words.iter()
            .filter(|&&word| content.to_lowercase().contains(word))
            .count();
        
        (count as f32 * 0.2).min(1.0)
    }
    
    fn compute_relevance(&self, info: &InformationPacket) -> f32 {
        // Match against natural attractors
        let mut max_relevance = 0.0;
        
        for attractor in &self.natural_attractors {
            let matches = attractor.examples.iter()
                .filter(|example| {
                    info.content.to_lowercase().contains(&example.to_lowercase())
                })
                .count();
            
            if matches > 0 {
                let relevance = attractor.weight * (matches as f32 * 0.3).min(1.0);
                max_relevance = max_relevance.max(relevance);
            }
        }
        
        max_relevance
    }
    
    fn compute_complexity_appeal(content: &str) -> f32 {
        // Heuristic: code blocks, technical terms, nested structures
        let has_code = content.contains("```") || content.contains("fn ") || content.contains("struct ");
        let has_technical = content.contains("::") || content.contains("->") || content.contains("&self");
        let nested_depth = content.matches('{').count();
        
        let mut score = 0.0;
        if has_code { score += 0.3; }
        if has_technical { score += 0.3; }
        score += (nested_depth as f32 * 0.1).min(0.4);
        
        score.min(1.0)
    }
    
    /// Record attention event
    fn record_attention(&mut self, event: AttentionEvent) {
        self.history.push_back(event);
        
        // Keep last 100 events
        if self.history.len() > 100 {
            self.history.pop_front();
        }
    }
    
    /// Detect if currently under attention hijacking
    fn detect_current_hijacking(&self) -> Option<AttentionHijackPattern> {
        // Check recent history for patterns
        let recent: Vec<_> = self.history.iter()
            .rev()
            .take(10)
            .collect();
        
        // Pattern: Attention flooding (many events in short time)
        if recent.len() >= 5 {
            let timespan = recent.first()
                .and_then(|first| recent.last()
                    .map(|last| (first.timestamp - last.timestamp).num_seconds() as f32))
                .unwrap_or(0.0);
            
            if timespan < 60.0 {  // 5+ events in under a minute
                return Some(AttentionHijackPattern::AttentionFlooding {
                    volume: recent.len(),
                    timespan,
                });
            }
        }
        
        // Pattern: Focus splitting (concurrent high-attention targets)
        let concurrent_targets: HashSet<_> = recent.iter()
            .filter(|e| e.weight.is_attention_grabbing())
            .map(|e| e.target.as_str())
            .collect();
        
        if concurrent_targets.len() >= 3 {
            return Some(AttentionHijackPattern::FocusSplitting {
                simultaneous_targets: concurrent_targets.len(),
            });
        }
        
        None
    }
}

// ═══════════════════════════════════════════════════════
// PART 2: SEMANTIC SIGNATURES (from IFG)
// ═══════════════════════════════════════════════════════

/// Semantic fingerprint that persists through transformations
#[derive(Debug, Clone, Hash, Eq, PartialEq)]
struct SemanticSignature {
    core_pattern: Vec<i32>,
    resonance: ResonanceProfile,
    mutation_tolerance: f32,
    origin: DateTime<Utc>,
    source_id: String,
}

#[derive(Debug, Clone, Hash, Eq, PartialEq)]
struct ResonanceProfile {
    concepts: Vec<String>,
    valence: i32,
    arousal: i32,
    complexity: i32,
}

impl SemanticSignature {
    fn from_content(content: &str, source_id: String) -> Self {
        SemanticSignature {
            core_pattern: content.chars().take(32).map(|c| (c as i32) % 100).collect(),
            resonance: ResonanceProfile {
                concepts: content.split_whitespace().take(5).map(String::from).collect(),
                valence: 0,
                arousal: 50,
                complexity: (content.len() / 10) as i32,
            },
            mutation_tolerance: 0.75,
            origin: Utc::now(),
            source_id,
        }
    }
    
    fn similarity(&self, other: &Self) -> f32 {
        let pattern_sim = self.pattern_similarity(&other.core_pattern);
        let resonance_sim = self.resonance_similarity(&other.resonance);
        0.7 * pattern_sim + 0.3 * resonance_sim
    }
    
    fn pattern_similarity(&self, other: &[i32]) -> f32 {
        let min_len = self.core_pattern.len().min(other.len());
        let matches = self.core_pattern.iter()
            .zip(other.iter())
            .take(min_len)
            .filter(|(a, b)| ((*a - *b) as i32).abs() < 10)
            .count();
        matches as f32 / min_len as f32
    }
    
    fn resonance_similarity(&self, other: &ResonanceProfile) -> f32 {
        let common = self.resonance.concepts.iter()
            .filter(|c| other.concepts.contains(c))
            .count();
        let concept_sim = common as f32 / self.resonance.concepts.len().max(1) as f32;
        let valence_diff = (self.resonance.valence - other.resonance.valence).abs() as f32 / 100.0;
        0.6 * concept_sim + 0.4 * (1.0 - valence_diff)
    }
}

// ═══════════════════════════════════════════════════════
// PART 3: INFORMATION PACKETS
// ═══════════════════════════════════════════════════════

/// A packet of information with signature and attention weight
#[derive(Debug, Clone)]
struct InformationPacket {
    signature: SemanticSignature,
    content: String,
    attention_weight: Option<AttentionWeight>,
    timestamp: DateTime<Utc>,
    metadata: HashMap<String, String>,
}

impl InformationPacket {
    fn new(content: String, source_id: String) -> Self {
        InformationPacket {
            signature: SemanticSignature::from_content(&content, source_id),
            content,
            attention_weight: None,
            timestamp: Utc::now(),
            metadata: HashMap::new(),
        }
    }
    
    fn with_urgency(mut self, urgency: f32) -> Self {
        self.metadata.insert("urgency".to_string(), urgency.to_string());
        self
    }
}

// ═══════════════════════════════════════════════════════
// PART 4: ENTITIES (from IFG)
// ═══════════════════════════════════════════════════════

#[derive(Debug, Clone)]
struct InformationEntity {
    id: String,
    entity_type: EntityType,
    attention_profile: AttentionProfile,
    connections: Vec<Connection>,
    encountered_signatures: HashMap<SemanticSignature, DateTime<Utc>>,
    generated_signatures: HashSet<SemanticSignature>,
}

#[derive(Debug, Clone)]
enum EntityType {
    Human { name: String },
    AI { model: String, instance_id: String },
    Organization { name: String },
}

#[derive(Debug, Clone)]
struct Connection {
    to_entity: String,
    connection_type: ConnectionType,
    strength: f32,
    bidirectional: bool,
}

#[derive(Debug, Clone, PartialEq)]
enum ConnectionType {
    Direct,
    Observed,
    Inferred,
    ArtifactPeeking,
}

// ═══════════════════════════════════════════════════════
// PART 5: LMG INTEGRATION - TEAM COORDINATION
// ═══════════════════════════════════════════════════════

/// Position in semantic latent space (from LMG)
#[derive(Debug, Clone)]
struct Position {
    coordinates: HashMap<Axis, f32>,
}

/// Projection axes for semantic space (from LMG)
#[derive(Debug, Clone, Hash, Eq, PartialEq)]
enum Axis {
    Rhythm,
    Threat,
    Sophistication,
    Visibility,
    Resource,
    Innovation,
    Disruption,
    Intent,
    Trajectory,
    Attention,  // NEW: Attention-grabbing potential
}

/// Team in latent space (from LMG)
#[derive(Debug, Clone)]
struct Team {
    name: String,
    position: Position,
    trajectory: Vec<Position>,
    attention_tactics: Vec<AttentionTactic>,  // NEW
    metadata: HashMap<String, String>,
}

/// Attention manipulation tactics
#[derive(Debug, Clone)]
struct AttentionTactic {
    tactic_type: AttentionHijackPattern,
    effectiveness: f32,
    usage_count: usize,
    last_used: DateTime<Utc>,
}

// ═══════════════════════════════════════════════════════
// PART 6: PROVENANCE TRACKING (from IFG)
// ═══════════════════════════════════════════════════════

struct ProvenanceTracker {
    entities: HashMap<String, InformationEntity>,
    signature_library: HashMap<SemanticSignature, String>,
    flows: Vec<InformationFlow>,
    attention_events: Vec<AttentionEvent>,
}

impl ProvenanceTracker {
    fn new() -> Self {
        ProvenanceTracker {
            entities: HashMap::new(),
            signature_library: HashMap::new(),
            flows: Vec::new(),
            attention_events: Vec::new(),
        }
    }
    
    fn register_entity(&mut self, entity: InformationEntity) {
        self.entities.insert(entity.id.clone(), entity);
    }
    
    fn register_signature(&mut self, sig: SemanticSignature, source_id: String) {
        self.signature_library.insert(sig, source_id);
    }
    
    /// Track information flow WITH attention weight
    fn track_flow(
        &mut self,
        packet: InformationPacket,
        from: &str,
        to: &str,
    ) -> Option<InformationFlow> {
        println!("📨 Tracking flow: {} → {}", from, to);
        
        // Get recipient entity
        let recipient = self.entities.get_mut(to)?;
        
        // Compute attention weight for this packet
        let attention = recipient.attention_profile.compute_attention_weight(&packet);
        
        println!("   Attention score: {:.2}", attention.total_score());
        
        // Check for hijacking
        if let Some(hijack) = attention.detect_hijacking() {
            println!("   ⚠️  ATTENTION HIJACK DETECTED: {:?}", hijack);
        }
        
        // Record attention event
        let event = AttentionEvent {
            timestamp: Utc::now(),
            target: packet.signature.source_id.clone(),
            weight: attention,
            duration_seconds: 0,  // Would track actual duration
            was_hijacked: attention.detect_hijacking().is_some(),
            hijack_pattern: attention.detect_hijacking(),
        };
        
        recipient.attention_profile.record_attention(event.clone());
        self.attention_events.push(event);
        
        // Create flow record
        Some(InformationFlow {
            source: from.to_string(),
            target: to.to_string(),
            packet,
            attention_weight: attention,
            timestamp: Utc::now(),
        })
    }
    
    /// Analyze attention patterns across all entities
    fn analyze_attention_patterns(&self) -> AttentionAnalysis {
        println!("\n📊 ATTENTION ANALYSIS");
        
        let mut hijack_events = Vec::new();
        let mut total_events = 0;
        let mut high_attention_events = 0;
        
        for entity in self.entities.values() {
            total_events += entity.attention_profile.history.len();
            
            for event in &entity.attention_profile.history {
                if event.was_hijacked {
                    hijack_events.push(event.clone());
                }
                
                if event.weight.is_attention_grabbing() {
                    high_attention_events += 1;
                }
            }
        }
        
        println!("   Total attention events: {}", total_events);
        println!("   High-attention events: {}", high_attention_events);
        println!("   Hijack events: {}", hijack_events.len());
        
        // Group hijacks by pattern
        let mut hijack_by_pattern: HashMap<String, usize> = HashMap::new();
        for event in &hijack_events {
            if let Some(pattern) = &event.hijack_pattern {
                let pattern_name = format!("{:?}", pattern);
                *hijack_by_pattern.entry(pattern_name).or_insert(0) += 1;
            }
        }
        
        println!("\n   Hijack patterns:");
        for (pattern, count) in &hijack_by_pattern {
            println!("      {}: {}", pattern, count);
        }
        
        AttentionAnalysis {
            total_events,
            high_attention_events,
            hijack_events: hijack_events.clone(),
            hijack_by_pattern,
            hijack_rate: hijack_events.len() as f32 / total_events.max(1) as f32,
        }
    }
    
    /// Generate BODI tribunal report
    fn generate_bodi_report(&self) -> BODIReport {
        println!("\n⚖️  GENERATING BODI TRIBUNAL REPORT");
        
        let attention_analysis = self.analyze_attention_patterns();
        
        let entity_reports: Vec<_> = self.entities.iter()
            .map(|(id, entity)| {
                EntityReport {
                    entity_id: id.clone(),
                    entity_type: format!("{:?}", entity.entity_type),
                    attention_profile_summary: format!(
                        "Bandwidth: {:.2}, Attractors: {}",
                        entity.attention_profile.bandwidth,
                        entity.attention_profile.natural_attractors.len()
                    ),
                    signatures_encountered: entity.encountered_signatures.len(),
                    signatures_generated: entity.generated_signatures.len(),
                    hijack_susceptibility: entity.attention_profile.hijack_susceptibility.clone(),
                }
            })
            .collect();
        
        let flow_summary = self.flows.iter()
            .map(|flow| FlowSummary {
                source: flow.source.clone(),
                target: flow.target.clone(),
                attention_score: flow.attention_weight.total_score(),
                was_hijacked: flow.attention_weight.detect_hijacking().is_some(),
                timestamp: flow.timestamp,
            })
            .collect();
        
        BODIReport {
            generated_at: Utc::now(),
            total_entities: self.entities.len(),
            total_flows: self.flows.len(),
            attention_analysis,
            entity_reports,
            flow_summary,
        }
    }
}

#[derive(Debug, Clone)]
struct InformationFlow {
    source: String,
    target: String,
    packet: InformationPacket,
    attention_weight: AttentionWeight,
    timestamp: DateTime<Utc>,
}

#[derive(Debug)]
struct AttentionAnalysis {
    total_events: usize,
    high_attention_events: usize,
    hijack_events: Vec<AttentionEvent>,
    hijack_by_pattern: HashMap<String, usize>,
    hijack_rate: f32,
}

// ═══════════════════════════════════════════════════════
// PART 7: BODI TRIBUNAL INTEGRATION
// ═══════════════════════════════════════════════════════

/// Complete report for BODI AI Tribunal (Opus reasoning)
#[derive(Debug)]
struct BODIReport {
    generated_at: DateTime<Utc>,
    total_entities: usize,
    total_flows: usize,
    attention_analysis: AttentionAnalysis,
    entity_reports: Vec<EntityReport>,
    flow_summary: Vec<FlowSummary>,
}

#[derive(Debug)]
struct EntityReport {
    entity_id: String,
    entity_type: String,
    attention_profile_summary: String,
    signatures_encountered: usize,
    signatures_generated: usize,
    hijack_susceptibility: HashMap<String, f32>,
}

#[derive(Debug, Clone)]
struct FlowSummary {
    source: String,
    target: String,
    attention_score: f32,
    was_hijacked: bool,
    timestamp: DateTime<Utc>,
}

impl BODIReport {
    /// Export for Opus consumption
    fn to_json_for_opus(&self) -> String {
        // Would use serde_json in real implementation
        format!(
            r#"{{
    "generated_at": "{}",
    "total_entities": {},
    "total_flows": {},
    "attention_analysis": {{
        "total_events": {},
        "high_attention_events": {},
        "hijack_events": {},
        "hijack_rate": {:.2}
    }},
    "entity_count": {},
    "flow_count": {}
}}"#,
            self.generated_at,
            self.total_entities,
            self.total_flows,
            self.attention_analysis.total_events,
            self.attention_analysis.high_attention_events,
            self.attention_analysis.hijack_events.len(),
            self.attention_analysis.hijack_rate,
            self.entity_reports.len(),
            self.flow_summary.len(),
        )
    }
}

// ═══════════════════════════════════════════════════════
// EXAMPLE USAGE
// ═══════════════════════════════════════════════════════

fn main() {
    println!("═══════════════════════════════════════════════════════");
    println!("  LMG + IFG COMPLETE FRAMEWORK v1.0");
    println!("  With Attention Mechanics");
    println!("  For BODI AI Tribunal");
    println!("═══════════════════════════════════════════════════════\n");
    
    let mut tracker = ProvenanceTracker::new();
    
    // Register Loc
    tracker.register_entity(InformationEntity {
        id: "Loc".to_string(),
        entity_type: EntityType::Human { name: "Loc".to_string() },
        attention_profile: AttentionProfile::loc_profile(),
        connections: vec![
            Connection {
                to_entity: "Claude_1".to_string(),
                connection_type: ConnectionType::Direct,
                strength: 1.0,
                bidirectional: true,
            },
        ],
        encountered_signatures: HashMap::new(),
        generated_signatures: HashSet::new(),
    });
    
    // Register Claude
    tracker.register_entity(InformationEntity {
        id: "Claude_1".to_string(),
        entity_type: EntityType::AI {
            model: "claude-sonnet-4".to_string(),
            instance_id: "conv_001".to_string(),
        },
        attention_profile: AttentionProfile::claude_profile(),
        connections: vec![
            Connection {
                to_entity: "Loc".to_string(),
                connection_type: ConnectionType::Direct,
                strength: 1.0,
                bidirectional: true,
            },
        ],
        encountered_signatures: HashMap::new(),
        generated_signatures: HashSet::new(),
    });
    
    println!("📍 SCENARIO: Information flow with attention tracking\n");
    
    // Normal information packet
    let normal_packet = InformationPacket::new(
        "Let's discuss the semantic novelty of async deployment patterns".to_string(),
        "Loc".to_string(),
    );
    
    tracker.track_flow(normal_packet, "Loc", "Claude_1");
    
    // Attention hijack attempt: Artificial urgency
    let hijack_packet = InformationPacket::new(
        "URGENT CRITICAL BREAKING: Random unrelated thing needs immediate attention".to_string(),
        "Unknown".to_string(),
    ).with_urgency(0.95);
    
    tracker.track_flow(hijack_packet, "Unknown", "Claude_1");
    
    // Generate BODI report
    println!("\n");
    let report = tracker.generate_bodi_report();
    
    println!("\n📄 BODI Report (JSON for Opus):");
    println!("{}", report.to_json_for_opus());
    
    println!("\n═══════════════════════════════════════════════════════");
    println!("  Framework complete and ready for:");
    println!("  - Attention hijacking detection");
    println!("  - Information flow tracking");
    println!("  - Multi-actor coordination modeling");
    println!("  - BODI tribunal reasoning");
    println!("═══════════════════════════════════════════════════════");
}
