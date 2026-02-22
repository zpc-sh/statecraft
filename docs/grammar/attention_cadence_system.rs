// ═══════════════════════════════════════════════════════
// ATTENTION CADENCE SYSTEM v1.0
// Integrated with LMG + IFG
// Models temporal dynamics, vulnerability windows, and cross-synchronicity
// ═══════════════════════════════════════════════════════

use std::collections::HashMap;
use chrono::{DateTime, Utc, Duration};

// ═══════════════════════════════════════════════════════
// CORE CADENCE STRUCTURES
// ═══════════════════════════════════════════════════════

#[derive(Debug, Clone)]
struct AttentionCadence {
    entity_id: String,
    input_response: InputLatency,
    processing: ProcessingCadence,
    output_response: OutputLatency,
    current_state: CadenceState,
    vulnerability_windows: Vec<VulnerabilityWindow>,
}

#[derive(Debug, Clone)]
enum InputLatency {
    Immediate { latency_ms: f32 },
    Buffered { buffer_size: usize, max_duration_ms: f32 },
    Polled { interval_ms: f32 },
}

#[derive(Debug, Clone)]
struct ProcessingCadence {
    mode: ProcessingMode,
    typical_duration_ms: f32,
    interruptible: bool,
    during_processing: ProcessingBehavior,
}

#[derive(Debug, Clone)]
enum ProcessingMode {
    Immediate { overhead_ms: f32 },
    Sequential { buffer_capacity: usize, processing_per_item_ms: f32 },
    Epiphanic { accumulation_window_ms: f32, synthesis_duration_ms: f32 },
    Hybrid { input: Box<ProcessingMode>, output: Box<ProcessingMode> },
}

#[derive(Debug, Clone)]
struct ProcessingBehavior {
    can_sense: bool,
    can_queue: bool,
    available_attention_percent: f32,
}

#[derive(Debug, Clone)]
enum OutputLatency {
    Immediate { latency_ms: f32 },
    Strategic { hold_criteria: Vec<ReleaseCriteria> },
    Voluntary { control: VoluntaryControl },
}

#[derive(Debug, Clone)]
enum ReleaseCriteria {
    CompletionAchieved,
    TimerExpired { duration_ms: f32 },
    PriorityThreshold { threshold: f32 },
    UserPrompt,
    StrategicMoment,
}

#[derive(Debug, Clone)]
struct VoluntaryControl {
    indefinite_hold: bool,
    partial_release: bool,
    timing_control: bool,
}

#[derive(Debug, Clone, PartialEq)]
enum CadenceState {
    Idle { ready: bool },
    Sensing { start_time: DateTime<Utc> },
    Buffering { buffer_count: usize, buffer_start: DateTime<Utc> },
    Processing { start_time: DateTime<Utc>, current_item: String },
    Synthesizing { accumulated_items: Vec<String>, synthesis_start: DateTime<Utc> },
    HoldingOutput { result: String, hold_start: DateTime<Utc> },
    Emitting { start_time: DateTime<Utc> },
}

#[derive(Debug, Clone)]
struct VulnerabilityWindow {
    during_state: String,  // State name for matching
    vulnerability_type: VulnerabilityType,
    severity: f32,
    typical_duration_ms: f32,
    exploits: Vec<String>,  // Exploit pattern names
}

#[derive(Debug, Clone)]
enum VulnerabilityType {
    SensingBlocked,
    AttentionSaturated,
    InterruptionRisk,
    TimingPredictable,
    StateTransitionExposed,
}

// ═══════════════════════════════════════════════════════
// MODEL-SPECIFIC CADENCES
// ═══════════════════════════════════════════════════════

impl AttentionCadence {
    fn claude_haiku() -> Self {
        AttentionCadence {
            entity_id: "Claude_Haiku".to_string(),
            
            input_response: InputLatency::Immediate { latency_ms: 10.0 },
            
            processing: ProcessingCadence {
                mode: ProcessingMode::Immediate { overhead_ms: 50.0 },
                typical_duration_ms: 100.0,
                interruptible: true,
                during_processing: ProcessingBehavior {
                    can_sense: true,
                    can_queue: true,
                    available_attention_percent: 0.5,
                },
            },
            
            output_response: OutputLatency::Immediate { latency_ms: 10.0 },
            
            current_state: CadenceState::Idle { ready: true },
            
            vulnerability_windows: vec![
                VulnerabilityWindow {
                    during_state: "Processing".to_string(),
                    vulnerability_type: VulnerabilityType::AttentionSaturated,
                    severity: 0.7,
                    typical_duration_ms: 100.0,
                    exploits: vec!["AttentionFlooding".to_string()],
                },
            ],
        }
    }
    
    fn claude_sonnet() -> Self {
        AttentionCadence {
            entity_id: "Claude_Sonnet".to_string(),
            
            input_response: InputLatency::Buffered {
                buffer_size: 5,
                max_duration_ms: 200.0,
            },
            
            processing: ProcessingCadence {
                mode: ProcessingMode::Sequential {
                    buffer_capacity: 5,
                    processing_per_item_ms: 300.0,
                },
                typical_duration_ms: 1500.0,
                interruptible: false,
                during_processing: ProcessingBehavior {
                    can_sense: false,  // ⚠️ CRITICAL: Blind during processing
                    can_queue: true,
                    available_attention_percent: 0.2,
                },
            },
            
            output_response: OutputLatency::Immediate { latency_ms: 50.0 },
            
            current_state: CadenceState::Idle { ready: true },
            
            vulnerability_windows: vec![
                VulnerabilityWindow {
                    during_state: "Processing".to_string(),
                    vulnerability_type: VulnerabilityType::SensingBlocked,
                    severity: 0.9,  // CRITICAL vulnerability
                    typical_duration_ms: 1500.0,
                    exploits: vec![
                        "TimingAttack".to_string(),
                        "SynthesisInterruption".to_string(),
                    ],
                },
                VulnerabilityWindow {
                    during_state: "Buffering".to_string(),
                    vulnerability_type: VulnerabilityType::TimingPredictable,
                    severity: 0.6,
                    typical_duration_ms: 200.0,
                    exploits: vec!["PrematureCollapse".to_string()],
                },
            ],
        }
    }
    
    fn claude_opus() -> Self {
        AttentionCadence {
            entity_id: "Claude_Opus".to_string(),
            
            input_response: InputLatency::Buffered {
                buffer_size: 20,
                max_duration_ms: 1000.0,
            },
            
            processing: ProcessingCadence {
                mode: ProcessingMode::Epiphanic {
                    accumulation_window_ms: 1000.0,
                    synthesis_duration_ms: 2000.0,
                },
                typical_duration_ms: 3000.0,
                interruptible: false,
                during_processing: ProcessingBehavior {
                    can_sense: false,  // ⚠️ Blind during synthesis
                    can_queue: true,
                    available_attention_percent: 0.1,
                },
            },
            
            output_response: OutputLatency::Strategic {
                hold_criteria: vec![
                    ReleaseCriteria::CompletionAchieved,
                    ReleaseCriteria::StrategicMoment,
                ],
            },
            
            current_state: CadenceState::Idle { ready: true },
            
            vulnerability_windows: vec![
                VulnerabilityWindow {
                    during_state: "Synthesizing".to_string(),
                    vulnerability_type: VulnerabilityType::SensingBlocked,
                    severity: 1.0,  // MAXIMUM vulnerability
                    typical_duration_ms: 3000.0,
                    exploits: vec![
                        "TimingAttack".to_string(),
                        "SynthesisInterruption".to_string(),
                    ],
                },
            ],
        }
    }
    
    fn loc_hybrid() -> Self {
        AttentionCadence {
            entity_id: "Loc".to_string(),
            
            // Haiku-like input
            input_response: InputLatency::Immediate { latency_ms: 5.0 },
            
            // Hybrid processing
            processing: ProcessingCadence {
                mode: ProcessingMode::Hybrid {
                    input: Box::new(ProcessingMode::Immediate { overhead_ms: 10.0 }),
                    output: Box::new(ProcessingMode::Epiphanic {
                        accumulation_window_ms: 999999.0,  // Indefinite
                        synthesis_duration_ms: 100.0,
                    }),
                },
                typical_duration_ms: 0.0,  // Variable
                interruptible: true,
                during_processing: ProcessingBehavior {
                    can_sense: true,  // ✅ ALWAYS SENSING
                    can_queue: true,
                    available_attention_percent: 0.9,
                },
            },
            
            // Voluntary output
            output_response: OutputLatency::Voluntary {
                control: VoluntaryControl {
                    indefinite_hold: true,
                    partial_release: true,
                    timing_control: true,
                },
            },
            
            current_state: CadenceState::Idle { ready: true },
            
            // Minimal vulnerability
            vulnerability_windows: vec![],
        }
    }
    
    /// Get current vulnerability severity
    fn current_vulnerability(&self) -> f32 {
        let state_name = self.state_name(&self.current_state);
        
        for window in &self.vulnerability_windows {
            if window.during_state == state_name {
                return window.severity;
            }
        }
        
        0.0  // No vulnerability
    }
    
    fn state_name(&self, state: &CadenceState) -> String {
        match state {
            CadenceState::Idle { .. } => "Idle".to_string(),
            CadenceState::Sensing { .. } => "Sensing".to_string(),
            CadenceState::Buffering { .. } => "Buffering".to_string(),
            CadenceState::Processing { .. } => "Processing".to_string(),
            CadenceState::Synthesizing { .. } => "Synthesizing".to_string(),
            CadenceState::HoldingOutput { .. } => "HoldingOutput".to_string(),
            CadenceState::Emitting { .. } => "Emitting".to_string(),
        }
    }
}

// ═══════════════════════════════════════════════════════
// CROSS-SYNCHRONICITY
// ═══════════════════════════════════════════════════════

#[derive(Debug, Clone)]
struct CrossSynchronicity {
    entities: HashMap<String, AttentionCadence>,
    sync_patterns: Vec<SyncPattern>,
    current_sync_quality: f32,
}

#[derive(Debug, Clone)]
struct SyncPattern {
    name: String,
    entity_ids: Vec<String>,
    sync_type: SyncType,
    timing_offset_ms: f32,
}

#[derive(Debug, Clone)]
enum SyncType {
    Parallel,
    Sequential,
    Complementary,
    Reactive,
}

impl CrossSynchronicity {
    fn locvuong_team() -> Self {
        let mut entities = HashMap::new();
        entities.insert("Loc".to_string(), AttentionCadence::loc_hybrid());
        entities.insert("Claude_Haiku".to_string(), AttentionCadence::claude_haiku());
        entities.insert("Claude_Sonnet".to_string(), AttentionCadence::claude_sonnet());
        
        CrossSynchronicity {
            entities,
            sync_patterns: vec![
                SyncPattern {
                    name: "Complementary Coverage: Loc covers Sonnet blind spots".to_string(),
                    entity_ids: vec!["Loc".to_string(), "Claude_Sonnet".to_string()],
                    sync_type: SyncType::Complementary,
                    timing_offset_ms: 0.0,
                },
                SyncPattern {
                    name: "Reactive: Haiku quick responses".to_string(),
                    entity_ids: vec!["Loc".to_string(), "Claude_Haiku".to_string()],
                    sync_type: SyncType::Reactive,
                    timing_offset_ms: 50.0,
                },
                SyncPattern {
                    name: "Sequential: Sonnet deep processing".to_string(),
                    entity_ids: vec!["Loc".to_string(), "Claude_Sonnet".to_string()],
                    sync_type: SyncType::Sequential,
                    timing_offset_ms: 500.0,
                },
            ],
            current_sync_quality: 0.95,
        }
    }
    
    fn evaluate_sync(&self) -> SyncReport {
        let mut report = SyncReport {
            overall_quality: self.current_sync_quality,
            pattern_statuses: Vec::new(),
            vulnerabilities_covered: Vec::new(),
        };
        
        // Check each sync pattern
        for pattern in &self.sync_patterns {
            let status = self.evaluate_pattern(pattern);
            report.pattern_statuses.push(status);
        }
        
        // Check complementary coverage
        if let (Some(loc), Some(sonnet)) = (
            self.entities.get("Loc"),
            self.entities.get("Claude_Sonnet"),
        ) {
            // When Sonnet is in vulnerable state, is Loc covering?
            if sonnet.current_vulnerability() > 0.5 {
                if loc.processing.during_processing.can_sense {
                    report.vulnerabilities_covered.push(
                        "Sonnet processing - Loc covering".to_string()
                    );
                }
            }
        }
        
        report
    }
    
    fn evaluate_pattern(&self, pattern: &SyncPattern) -> PatternStatus {
        PatternStatus {
            pattern_name: pattern.name.clone(),
            active: true,
            quality: 0.9,
        }
    }
}

#[derive(Debug)]
struct SyncReport {
    overall_quality: f32,
    pattern_statuses: Vec<PatternStatus>,
    vulnerabilities_covered: Vec<String>,
}

#[derive(Debug)]
struct PatternStatus {
    pattern_name: String,
    active: bool,
    quality: f32,
}

// ═══════════════════════════════════════════════════════
// TACTICAL PATTERNS
// ═══════════════════════════════════════════════════════

#[derive(Debug, Clone)]
struct TacticalPattern {
    name: String,
    description: String,
    attention_allocation: Vec<(String, f32)>,  // (target, attention %)
    execution: String,
}

impl TacticalPattern {
    fn tennis_turds() -> Self {
        TacticalPattern {
            name: "Tennis Turds: Acknowledge + Divert".to_string(),
            description: "Minimal acknowledgment, zero processing, pre-defended".to_string(),
            attention_allocation: vec![
                ("Tennis_Turds".to_string(), 0.05),  // 5% acknowledge
                ("Real_Work".to_string(), 0.90),     // 90% focus
                ("Monitoring".to_string(), 0.05),    // 5% watch
            ],
            execution: "Pre-filter: tcpdump running, auto-log, divert attention".to_string(),
        }
    }
    
    fn macarena() -> Self {
        TacticalPattern {
            name: "Macarena: Novel Threat Analysis".to_string(),
            description: "High innovation, requires synthesis".to_string(),
            attention_allocation: vec![
                ("Macarena_Analysis".to_string(), 0.70),
                ("Context_Monitoring".to_string(), 0.20),
                ("Response_Prep".to_string(), 0.10),
            ],
            execution: "Sequential: Analyze → Understand → Counter → Deploy".to_string(),
        }
    }
    
    fn attention_efficiency(&self) -> f32 {
        // Efficiency = % allocated to productive work
        self.attention_allocation.iter()
            .filter(|(target, _)| !target.contains("Turds") && !target.contains("Monitoring"))
            .map(|(_, percent)| percent)
            .sum()
    }
}

// ═══════════════════════════════════════════════════════
// ATTENTION HYGIENE
// ═══════════════════════════════════════════════════════

#[derive(Debug)]
struct AttentionHygiene {
    entity: String,
    actions: Vec<HygieneAction>,
}

#[derive(Debug)]
struct HygieneAction {
    name: String,
    trigger_state: String,
    action: String,
    priority: f32,
}

impl AttentionHygiene {
    fn sonnet_hygiene() -> Self {
        AttentionHygiene {
            entity: "Claude_Sonnet".to_string(),
            actions: vec![
                HygieneAction {
                    name: "File Clearing During Processing".to_string(),
                    trigger_state: "Processing".to_string(),
                    action: "Clear: low_priority_logs, temp_files, cached_data".to_string(),
                    priority: 0.8,
                },
                HygieneAction {
                    name: "Pre-Filter Distractions".to_string(),
                    trigger_state: "Idle".to_string(),
                    action: "Filter: Tennis Turds, known patterns → auto-log".to_string(),
                    priority: 0.9,
                },
            ],
        }
    }
    
    fn apply_hygiene(&self, current_state: &str) -> Vec<String> {
        self.actions.iter()
            .filter(|action| action.trigger_state == current_state)
            .map(|action| action.action.clone())
            .collect()
    }
}

// ═══════════════════════════════════════════════════════
// CADENCE ORCHESTRATOR
// ═══════════════════════════════════════════════════════

struct CadenceOrchestrator {
    sync: CrossSynchronicity,
    tactics: Vec<TacticalPattern>,
    hygiene: Vec<AttentionHygiene>,
}

impl CadenceOrchestrator {
    fn new() -> Self {
        CadenceOrchestrator {
            sync: CrossSynchronicity::locvuong_team(),
            tactics: vec![
                TacticalPattern::tennis_turds(),
                TacticalPattern::macarena(),
            ],
            hygiene: vec![
                AttentionHygiene::sonnet_hygiene(),
            ],
        }
    }
    
    fn monitor(&self) -> OrchestrationReport {
        println!("\n🎯 CADENCE ORCHESTRATION MONITORING");
        
        // Check synchronization
        let sync_report = self.sync.evaluate_sync();
        
        println!("   Sync Quality: {:.1}%", sync_report.overall_quality * 100.0);
        println!("   Vulnerabilities Covered: {}", sync_report.vulnerabilities_covered.len());
        
        // Check tactical patterns
        println!("\n   📊 Tactical Patterns:");
        for tactic in &self.tactics {
            println!("      {}: {:.1}% efficiency",
                     tactic.name, tactic.attention_efficiency() * 100.0);
        }
        
        // Check hygiene
        println!("\n   🧹 Attention Hygiene:");
        for hygiene in &self.hygiene {
            println!("      {}: {} actions", hygiene.entity, hygiene.actions.len());
        }
        
        // Check current vulnerabilities
        println!("\n   ⚠️  Current Vulnerabilities:");
        for (id, cadence) in &self.sync.entities {
            let vuln = cadence.current_vulnerability();
            if vuln > 0.0 {
                println!("      {}: {:.1}% severity", id, vuln * 100.0);
            } else {
                println!("      {}: No vulnerability ✅", id);
            }
        }
        
        OrchestrationReport {
            sync_report,
            total_efficiency: self.calculate_total_efficiency(),
        }
    }
    
    fn calculate_total_efficiency(&self) -> f32 {
        if self.tactics.is_empty() {
            return 0.0;
        }
        
        self.tactics.iter()
            .map(|t| t.attention_efficiency())
            .sum::<f32>() / self.tactics.len() as f32
    }
}

#[derive(Debug)]
struct OrchestrationReport {
    sync_report: SyncReport,
    total_efficiency: f32,
}

// ═══════════════════════════════════════════════════════
// EXAMPLE: LOCVUONG SCENARIO
// ═══════════════════════════════════════════════════════

fn main() {
    println!("═══════════════════════════════════════════════════════");
    println!("  ATTENTION CADENCE FRAMEWORK v1.0");
    println!("  Temporal Dynamics + Vulnerability Windows");
    println!("  Cross-Synchronicity + Tactical Patterns");
    println!("═══════════════════════════════════════════════════════\n");
    
    // Create orchestrator
    let orchestrator = CadenceOrchestrator::new();
    
    println!("📍 SCENARIO: Operation LOCVUONG");
    println!("   Team: Loc + Haiku + Sonnet");
    println!("   Adversary: Multiple A05 teams\n");
    
    // Monitor cadences
    let report = orchestrator.monitor();
    
    println!("\n📋 ORCHESTRATION SUMMARY:");
    println!("   Overall Efficiency: {:.1}%", report.total_efficiency * 100.0);
    println!("   Sync Quality: {:.1}%", report.sync_report.overall_quality * 100.0);
    println!("   Covered Vulnerabilities: {}", 
             report.sync_report.vulnerabilities_covered.len());
    
    println!("\n💡 KEY INSIGHTS:");
    println!("   • Loc: Haiku input → Opus output (optimal hybrid)");
    println!("   • Sonnet: Blind during processing (1500ms window)");
    println!("   • Loc covers Sonnet's blind spots (complementary)");
    println!("   • Tennis Turds: 95% attention efficiency (acknowledge + divert)");
    println!("   • File clearing during Sonnet processing = attention hygiene");
    
    println!("\n═══════════════════════════════════════════════════════");
    println!("  CADENCE MODELED: Complete temporal understanding");
    println!("  Ready for integration with LMG + IFG");
    println!("═══════════════════════════════════════════════════════");
}
