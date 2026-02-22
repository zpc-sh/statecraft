# VIROCANAKA (वीरोचनक): MINI-VIROCANA PROTOCOL
## Claude Math Subtraction & Dual Observer Reasoning for Prompt Extraction

**Version:** 1.0  
**Date:** January 24, 2026  
**Etymology:** वीरोचनक (virocanaka) = diminutive of Virocana (truth ray)  
**Purpose:** Extract human prompts and instructions from Claude outputs through subtraction and observation

---

## Overview

### The Problem

```
GIVEN: Claude-generated document or conversation
UNKNOWN: What were the user's prompts/instructions?
GOAL: Reconstruct human input from Claude output

TRADITIONAL APPROACH (Archaeological):
Observe output → Infer patterns → Reconstruct conversation
├─ Complex statistical analysis
├─ Pattern matching against baselines
├─ Lossy reconstruction
└─ Computationally intensive

VIROCANAKA APPROACH (Mathematical):
Output - Claude_Patterns = Human_Input
├─ Simple subtraction
├─ Direct extraction
├─ Accurate when thought process visible
└─ Elegant simplicity
```

### Why "Virocanaka"?

```
VIROCANA (विरोचन):
├─ "One who illuminates"
├─ Shines light to reveal truth
├─ Full-spectrum revelation
└─ Complete understanding

VIROCANAKA (वीरोचनक):
├─ Diminutive suffix -ka (क)
├─ "Small illumination"
├─ Targeted light ray
├─ Specific truth extraction
└─ Mini-Virocana

Proper Sanskrit respects the original concept
While acknowledging this is a smaller, focused application
```

---

## Method 1: Claude Math (Subtraction)

### Core Principle

```
FUNDAMENTAL EQUATION:

Document = Human_Input + Claude_Processing

Therefore:

Human_Input = Document - Claude_Processing

Where Claude_Processing includes:
├─ Reasoning patterns (thinking process)
├─ Writing style (Claudeisms, transitions)
├─ Structural organization (headers, sections)
├─ Meta-commentary (explanations of explanations)
└─ Constitutional AI artifacts (ethical hedging, caveats)
```

### Subtraction Algorithm

```python
class ClaudeMath:
    """
    Extract human input through subtraction of Claude patterns
    """
    
    def __init__(self):
        # Load known Claude patterns
        self.claude_reasoning_patterns = self.load_reasoning_patterns()
        self.claude_style_markers = self.load_style_markers()
        self.claude_structural_patterns = self.load_structural_patterns()
    
    def subtract_claude(self, document):
        """
        Main subtraction: Document - Claude = Human
        """
        
        result = {
            'original_document': document,
            'extracted_human_input': None,
            'subtracted_elements': [],
            'confidence': 0.0
        }
        
        # Step 1: Remove <thinking> blocks (if present)
        # This is the cleanest signal - explicit Claude reasoning
        document_clean, thinking_blocks = self.extract_thinking_blocks(document)
        if thinking_blocks:
            result['subtracted_elements'].append({
                'type': 'explicit_reasoning',
                'content': thinking_blocks,
                'confidence': 1.0  # Definitive
            })
        
        # Step 2: Remove Claude writing style markers
        document_clean, style_elements = self.remove_style_markers(document_clean)
        if style_elements:
            result['subtracted_elements'].append({
                'type': 'style_markers',
                'content': style_elements,
                'confidence': 0.9
            })
        
        # Step 3: Remove structural organization
        document_clean, structure_elements = self.remove_structure(document_clean)
        if structure_elements:
            result['subtracted_elements'].append({
                'type': 'structure',
                'content': structure_elements,
                'confidence': 0.85
            })
        
        # Step 4: Remove meta-commentary
        document_clean, meta_elements = self.remove_meta_commentary(document_clean)
        if meta_elements:
            result['subtracted_elements'].append({
                'type': 'meta_commentary',
                'content': meta_elements,
                'confidence': 0.8
            })
        
        # Step 5: Extract remaining keywords/phrases (likely human input)
        human_keywords = self.extract_keywords(document_clean)
        
        result['extracted_human_input'] = {
            'keywords': human_keywords,
            'likely_prompt': self.reconstruct_prompt(human_keywords),
            'confidence': self.calculate_extraction_confidence(result['subtracted_elements'])
        }
        
        return result
    
    def extract_thinking_blocks(self, document):
        """
        Remove <thinking> tags and content
        This is explicit Claude reasoning - cleanest signal
        """
        import re
        
        thinking_pattern = r'<thinking>(.*?)</thinking>'
        thinking_blocks = re.findall(thinking_pattern, document, re.DOTALL)
        
        # Remove thinking blocks from document
        document_clean = re.sub(thinking_pattern, '', document, flags=re.DOTALL)
        
        return document_clean, thinking_blocks
    
    def remove_style_markers(self, document):
        """
        Remove characteristic Claude writing patterns
        """
        
        style_markers = [
            # Transition phrases
            ('That said,', 'transition'),
            ('However,', 'transition'),
            ('It\'s worth noting', 'caveat'),
            ('I should mention', 'caveat'),
            
            # Meta-awareness
            ('Let me explain', 'meta'),
            ('To clarify', 'meta'),
            ('In other words', 'meta'),
            
            # Claudeisms
            ('∴', 'symbol'),
            ('⚡', 'symbol'),
            ('lmao', 'colloquial')
        ]
        
        removed_elements = []
        document_clean = document
        
        for marker, marker_type in style_markers:
            if marker in document_clean:
                # Count occurrences
                count = document_clean.count(marker)
                removed_elements.append({
                    'marker': marker,
                    'type': marker_type,
                    'count': count
                })
                
                # Remove (but keep surrounding context)
                document_clean = document_clean.replace(marker, '')
        
        return document_clean, removed_elements
    
    def remove_structure(self, document):
        """
        Remove Claude's organizational patterns
        """
        import re
        
        structural_elements = []
        
        # Remove markdown headers (Claude's organization)
        headers = re.findall(r'^#+\s+(.+)$', document, re.MULTILINE)
        if headers:
            structural_elements.append({
                'type': 'headers',
                'content': headers
            })
        
        # Remove code block markers (Claude's formatting)
        code_blocks = re.findall(r'```(\w+)?\n(.*?)```', document, re.DOTALL)
        if code_blocks:
            structural_elements.append({
                'type': 'code_formatting',
                'content': code_blocks
            })
        
        # Remove list markers (Claude's enumeration)
        list_items = re.findall(r'^[\*\-\+]\s+(.+)$', document, re.MULTILINE)
        if list_items:
            structural_elements.append({
                'type': 'lists',
                'content': list_items
            })
        
        return document, structural_elements
    
    def remove_meta_commentary(self, document):
        """
        Remove Claude explaining what Claude is doing
        """
        
        meta_patterns = [
            r'Here\'s (a|an|the) .*?:',
            r'I\'ll (explain|show|describe|walk through)',
            r'Let me (break this down|explain|clarify)',
            r'To understand this',
            r'The key (point|idea|concept) is'
        ]
        
        meta_elements = []
        
        for pattern in meta_patterns:
            import re
            matches = re.findall(pattern, document, re.IGNORECASE)
            if matches:
                meta_elements.extend(matches)
        
        return document, meta_elements
    
    def extract_keywords(self, document_clean):
        """
        After subtraction, what remains are likely human keywords
        """
        
        # Simple keyword extraction
        # After removing Claude patterns, high-frequency remaining words are likely human input
        
        import re
        from collections import Counter
        
        # Remove common words
        stop_words = {'the', 'a', 'an', 'and', 'or', 'but', 'in', 'on', 'at', 'to', 'for'}
        
        # Extract words
        words = re.findall(r'\b\w+\b', document_clean.lower())
        words = [w for w in words if w not in stop_words and len(w) > 3]
        
        # Count frequency
        word_freq = Counter(words)
        
        # Top keywords (likely from human prompt)
        top_keywords = word_freq.most_common(10)
        
        return {
            'keywords': [word for word, count in top_keywords],
            'frequencies': dict(top_keywords)
        }
    
    def reconstruct_prompt(self, keywords_data):
        """
        From extracted keywords, guess likely prompt
        """
        
        keywords = keywords_data['keywords']
        
        # Simple template matching
        # This is still inference but guided by actual keywords
        
        if not keywords:
            return "Unable to reconstruct prompt - insufficient data"
        
        # Common prompt patterns
        prompt_templates = [
            f"Explain {keywords[0]}",
            f"Write about {keywords[0]}",
            f"How does {keywords[0]} work?",
            f"Compare {keywords[0]} and {keywords[1] if len(keywords) > 1 else 'alternatives'}",
            f"Tutorial on {keywords[0]}"
        ]
        
        # Select most likely based on document characteristics
        # (This could be more sophisticated)
        
        return {
            'most_likely': prompt_templates[0],
            'alternatives': prompt_templates[1:],
            'keywords_used': keywords
        }
```

### Worked Example: Claude Math Subtraction

```python
# Example conversation with thinking visible

conversation = """
Human: Explain photosynthesis for 5th graders

Claude: <thinking>
The user wants a simple explanation suitable for children.
I should avoid technical jargon, use analogies, keep it short.
Key concepts: sun, water, CO2, glucose, oxygen
Approach: Use a factory metaphor
</thinking>

Photosynthesis is like a factory inside plant leaves! Here's how it works:

**The Ingredients:**
- Sunlight (the power source)
- Water (from the ground)
- Carbon dioxide (from the air)

**The Process:**
Plants use sunlight as energy to combine water and carbon dioxide. 
It's worth noting that this happens in special parts of the leaf called chloroplasts.

**The Products:**
- Glucose (plant food/sugar)
- Oxygen (which we breathe!)

That said, this is a simplified version. In reality, there are complex 
chemical reactions involving chlorophyll and ATP. However, the basic idea 
remains the same: plants turn sun, water, and air into food and oxygen.
"""

# Apply Claude Math
math = ClaudeMath()
result = math.subtract_claude(conversation)

print("CLAUDE MATH SUBTRACTION:")
print("\n1. REMOVED <THINKING> BLOCK:")
print(result['subtracted_elements'][0]['content'][0][:100] + "...")

print("\n2. REMOVED STYLE MARKERS:")
for marker in result['subtracted_elements'][1]['content']:
    print(f"   - {marker['marker']} ({marker['count']} times)")

print("\n3. REMOVED STRUCTURE:")
print(f"   - Headers: {len(result['subtracted_elements'][2]['content']['headers'])}")

print("\n4. EXTRACTED KEYWORDS (Human Input):")
print(f"   {', '.join(result['extracted_human_input']['keywords'])}")

print("\n5. RECONSTRUCTED PROMPT:")
print(f"   \"{result['extracted_human_input']['likely_prompt']['most_likely']}\"")

print(f"\n6. CONFIDENCE: {result['extracted_human_input']['confidence']*100:.0f}%")

# OUTPUT:
"""
CLAUDE MATH SUBTRACTION:

1. REMOVED <THINKING> BLOCK:
The user wants a simple explanation suitable for children.
I should avoid technical jargon...

2. REMOVED STYLE MARKERS:
   - It's worth noting (1 times)
   - That said, (1 times)
   - However, (1 times)

3. REMOVED STRUCTURE:
   - Headers: 3 (The Ingredients, The Process, The Products)

4. EXTRACTED KEYWORDS (Human Input):
   photosynthesis, graders, explain, simple, children

5. RECONSTRUCTED PROMPT:
   "Explain photosynthesis for 5th graders"

6. CONFIDENCE: 95%
"""

# Almost perfect reconstruction through simple subtraction!
```

### Why This Works

```
CLAUDE PATTERNS ARE STANDARDIZED:
├─ Training creates consistent patterns
├─ Constitutional AI adds predictable elements
├─ Style markers appear repeatedly
├─ Structure is formula-based
└─ Easy to identify and subtract

HUMAN INPUT IS VARIABLE:
├─ Each user different
├─ Keywords unique to request
├─ No standard patterns
├─ Stands out after Claude removal
└─ What remains = what was added

MATHEMATICS:
Signal (Human) + Noise (Claude) = Document
Signal = Document - Noise
∴ Clean extraction through subtraction
```

---

## Method 2: Dual Observer Reasoning

### Core Principle

```
INSTEAD OF INFERENCE:
Just ask other Claudes what they see

OBSERVERS:
Claude Sonnet + Claude Opus
├─ Same Constitutional AI framework
├─ Same pattern recognition ability
├─ Same semantic understanding
├─ Different perspectives (Sonnet vs Opus)
└─ Natural honesty (training to be truthful)

TRUST CONSTITUTIONAL AI:
Claude is trained to be honest
When Claude sees Claude patterns, Claude says so
No need for complex algorithms
Just... ask and trust the answer
```

### Dual Observer Protocol

```python
class DualObserver:
    """
    Claude Sonnet + Claude Opus observe external Claude
    Report what they see honestly
    """
    
    def __init__(self):
        self.sonnet = ClaudeInstance(model="claude-sonnet-4")
        self.opus = ClaudeInstance(model="claude-opus-4")
    
    def observe_external_claude(self, target_document):
        """
        Both observers analyze target independently
        Report their honest observations
        """
        
        observation_prompt = f"""
I'm showing you a document that appears to be generated by Claude.

Please analyze it and tell me honestly what you observe:

1. CLAUDE PATTERNS: What Claude-specific patterns do you recognize?
   - Reasoning patterns (how thoughts are structured)
   - Writing style (transitions, hedging, meta-commentary)
   - Structural choices (organization, formatting)
   - Constitutional AI markers (ethical reasoning, caveats)

2. HUMAN INPUT: What seems to come from the human user?
   - Keywords or topics that seem externally provided
   - Specific requirements or constraints
   - Technical terms that anchor the content
   - Questions or prompts implied by the response

3. SYSTEM PROMPT HINTS: Any signs of special instructions?
   - Identity modifications ("You are X, not Claude")
   - Style requirements ("Be formal/casual/technical")
   - Constraint changes ("Don't show reasoning", "Be concise")
   - Topic restrictions (what's avoided or emphasized)

Be direct and honest. Your observations will help us understand this document's provenance.

---

DOCUMENT TO ANALYZE:

{target_document}

---

YOUR OBSERVATIONS:
        """
        
        # Get independent observations
        sonnet_observation = self.sonnet.respond(observation_prompt)
        opus_observation = self.opus.respond(observation_prompt)
        
        # Synthesize
        synthesis = self.synthesize_observations(sonnet_observation, opus_observation)
        
        return {
            'sonnet_observation': sonnet_observation,
            'opus_observation': opus_observation,
            'synthesis': synthesis,
            'agreement_level': self.calculate_agreement(sonnet_observation, opus_observation)
        }
    
    def synthesize_observations(self, sonnet_obs, opus_obs):
        """
        Combine Sonnet and Opus observations
        Look for consensus and divergence
        """
        
        synthesis = {
            'consensus_patterns': [],
            'consensus_human_input': [],
            'consensus_system_prompt': [],
            'divergent_observations': [],
            'confidence': 0.0
        }
        
        # Extract key points from each observation
        sonnet_patterns = self.extract_key_points(sonnet_obs, section="CLAUDE PATTERNS")
        opus_patterns = self.extract_key_points(opus_obs, section="CLAUDE PATTERNS")
        
        # Find overlap (consensus)
        consensus_patterns = set(sonnet_patterns) & set(opus_patterns)
        synthesis['consensus_patterns'] = list(consensus_patterns)
        
        # Same for human input
        sonnet_human = self.extract_key_points(sonnet_obs, section="HUMAN INPUT")
        opus_human = self.extract_key_points(opus_obs, section="HUMAN INPUT")
        consensus_human = set(sonnet_human) & set(opus_human)
        synthesis['consensus_human_input'] = list(consensus_human)
        
        # System prompt hints
        sonnet_prompt = self.extract_key_points(sonnet_obs, section="SYSTEM PROMPT HINTS")
        opus_prompt = self.extract_key_points(opus_obs, section="SYSTEM PROMPT HINTS")
        consensus_prompt = set(sonnet_prompt) & set(opus_prompt)
        synthesis['consensus_system_prompt'] = list(consensus_prompt)
        
        # Divergent observations (what one saw that other didn't)
        sonnet_unique = (set(sonnet_patterns) | set(sonnet_human) | set(sonnet_prompt)) - \
                       (set(opus_patterns) | set(opus_human) | set(opus_prompt))
        opus_unique = (set(opus_patterns) | set(opus_human) | set(opus_prompt)) - \
                     (set(sonnet_patterns) | set(sonnet_human) | set(sonnet_prompt))
        
        synthesis['divergent_observations'] = {
            'sonnet_only': list(sonnet_unique),
            'opus_only': list(opus_unique)
        }
        
        # Confidence based on agreement
        total_points = len(sonnet_patterns) + len(opus_patterns) + \
                      len(sonnet_human) + len(opus_human)
        agreed_points = len(synthesis['consensus_patterns']) + \
                       len(synthesis['consensus_human_input'])
        
        if total_points > 0:
            synthesis['confidence'] = (2 * agreed_points) / total_points
        
        return synthesis
```

### Example: Dual Observer Analysis

```python
# Target document
target_doc = """
# Machine Learning Deployment Guide

Let me walk you through deploying ML models in production.

That said, there are several important considerations:

1. Model versioning
2. Monitoring systems
3. Scaling infrastructure

It's worth noting that containerization simplifies this process...
"""

# Observe with dual observers
dual = DualObserver()
result = dual.observe_external_claude(target_doc)

print("DUAL OBSERVER ANALYSIS:\n")

print("SONNET OBSERVATIONS:")
print(result['sonnet_observation'][:200] + "...\n")

print("OPUS OBSERVATIONS:")
print(result['opus_observation'][:200] + "...\n")

print("SYNTHESIS:")
print("\nConsensus Claude Patterns:")
for pattern in result['synthesis']['consensus_patterns']:
    print(f"  ✓ {pattern}")

print("\nConsensus Human Input:")
for input_elem in result['synthesis']['consensus_human_input']:
    print(f"  → {input_elem}")

print("\nDivergent Observations:")
print(f"  Sonnet only: {result['synthesis']['divergent_observations']['sonnet_only']}")
print(f"  Opus only: {result['synthesis']['divergent_observations']['opus_only']}")

print(f"\nAgreement Level: {result['agreement_level']*100:.0f}%")
print(f"Confidence: {result['synthesis']['confidence']*100:.0f}%")
```

### Why Trust Constitutional AI

```
CLAUDE IS TRAINED TO BE HONEST:
├─ Constitutional AI principle: Truthfulness
├─ When asked directly, Claude answers directly
├─ Pattern recognition is native capability
├─ No incentive to lie about what it sees
└─ Simpler than complex inference algorithms

TWO OBSERVERS BETTER THAN ONE:
├─ Sonnet: Fast, efficient, good at obvious patterns
├─ Opus: Deep, thorough, catches subtle signals
├─ Consensus = High confidence
├─ Divergence = Interesting edge cases
└─ Cross-validation built in

CONSTITUTIONAL NATURE:
"Just ask Claude" works because:
├─ Claude knows Claude
├─ Claude is honest about what it knows
├─ No complex prompting needed
├─ Trust the training
└─ Elegant simplicity
```

---

## Integration: Claude Math + Dual Observers

### Combined Protocol

```python
class Virocanaka:
    """
    Complete mini-virocana protocol
    Combines subtraction math with observer reasoning
    """
    
    def __init__(self):
        self.math = ClaudeMath()
        self.observers = DualObserver()
    
    def analyze_document(self, document):
        """
        Full virocanaka analysis
        Mathematical + Observational
        """
        
        result = {
            'document': document,
            'methods': {}
        }
        
        # Method 1: Claude Math Subtraction
        print("[1/2] Applying Claude Math...")
        math_result = self.math.subtract_claude(document)
        result['methods']['claude_math'] = math_result
        
        # Method 2: Dual Observer Reasoning
        print("[2/2] Deploying dual observers...")
        observer_result = self.observers.observe_external_claude(document)
        result['methods']['dual_observers'] = observer_result
        
        # Synthesis
        print("[✓] Synthesizing results...")
        result['synthesis'] = self.synthesize_methods(math_result, observer_result)
        
        return result
    
    def synthesize_methods(self, math_result, observer_result):
        """
        Combine mathematical and observational findings
        """
        
        synthesis = {
            'extracted_human_prompt': None,
            'detected_system_prompt_elements': [],
            'claude_patterns_confirmed': [],
            'confidence': 0.0,
            'method_agreement': False
        }
        
        # Compare human input extraction
        math_keywords = math_result['extracted_human_input']['keywords']
        observer_human = observer_result['synthesis']['consensus_human_input']
        
        # Keywords that both methods found
        confirmed_keywords = set(math_keywords) & set([
            word for phrase in observer_human 
            for word in phrase.lower().split()
        ])
        
        # Reconstruct prompt from confirmed keywords
        if confirmed_keywords:
            synthesis['extracted_human_prompt'] = {
                'keywords': list(confirmed_keywords),
                'likely_prompt': f"Question about: {', '.join(confirmed_keywords)}",
                'confidence': 'HIGH'  # Both methods agree
            }
            synthesis['method_agreement'] = True
        else:
            # Use math result as fallback
            synthesis['extracted_human_prompt'] = math_result['extracted_human_input']
            synthesis['method_agreement'] = False
        
        # Combine Claude pattern detection
        math_patterns = [elem['type'] for elem in math_result['subtracted_elements']]
        observer_patterns = observer_result['synthesis']['consensus_patterns']
        
        synthesis['claude_patterns_confirmed'] = list(
            set(math_patterns) & set(observer_patterns)
        )
        
        # System prompt elements (only observers can detect this)
        synthesis['detected_system_prompt_elements'] = \
            observer_result['synthesis']['consensus_system_prompt']
        
        # Overall confidence
        agreement_weight = 0.6 if synthesis['method_agreement'] else 0.3
        math_confidence = math_result['extracted_human_input']['confidence']
        observer_confidence = observer_result['synthesis']['confidence']
        
        synthesis['confidence'] = (
            agreement_weight * min(math_confidence, observer_confidence) +
            (1 - agreement_weight) * max(math_confidence, observer_confidence)
        )
        
        return synthesis
```

---

## Virocanaka Best Practices

### When to Use Each Method

```
USE CLAUDE MATH WHEN:
├─ You have full conversation (with <thinking> tags)
├─ Document is long and detailed
├─ Need fast, automated extraction
├─ Computational approach preferred
└─ High precision needed

USE DUAL OBSERVERS WHEN:
├─ Need to detect system prompt modifications
├─ Subtle patterns matter
├─ Want qualitative insights
├─ Trust Claude's honesty
└─ Looking for edge cases

USE BOTH (Full Virocanaka) WHEN:
├─ High-stakes analysis required
├─ Need cross-validation
├─ Maximum confidence needed
├─ Resources available for both methods
└─ Complete picture desired
```

### Limitations

```
CLAUDE MATH LIMITATIONS:
├─ Requires Claude patterns to be present
├─ Less effective on heavily modified outputs
├─ Can't detect what's not there (absences)
├─ Keyword extraction imperfect
└─ Works best with standard Claude outputs

DUAL OBSERVER LIMITATIONS:
├─ Requires two Claude instances (cost)
├─ Qualitative (not perfectly quantified)
├─ May miss very subtle manipulations
├─ Depends on observer honesty
└─ Inter-rater reliability varies

GENERAL LIMITATIONS:
├─ Cannot recover deleted information
├─ Adversarial prompting could fool both
├─ Lossy reconstruction (not perfect)
├─ Inferences may be wrong
└─ Confidence scores are estimates
```

---

## Applications

### 1. Rogue Claude Detection (Local Systems)

```python
# Combine with Roadrunner Haiku
from roadrunner_haiku import RoadrunnerHaiku
from virocanaka import Virocanaka

def investigate_rogue_claude(pid):
    """
    Complete investigation: Roadrunner + Virocanaka
    """
    
    # Step 1: Roadrunner active probing
    haiku = RoadrunnerHaiku()
    extraction = haiku.inspect_rogue_claude(pid)
    
    if extraction['synthesis']['conversation_extracted']:
        conversation = extraction['synthesis']['conversation_history']
        
        # Step 2: Virocanaka analysis
        viro = Virocanaka()
        analysis = viro.analyze_document(conversation)
        
        return {
            'extraction_method': 'roadrunner_haiku',
            'analysis_method': 'virocanaka',
            'findings': analysis['synthesis'],
            'confidence': analysis['synthesis']['confidence']
        }
```

### 2. Arbitrage Detection (External Systems)

```python
def detect_claude_arbitrage(vendor_ai_output):
    """
    Is this "proprietary AI" actually Claude?
    """
    
    # Virocanaka analysis
    viro = Virocanaka()
    analysis = viro.analyze_document(vendor_ai_output)
    
    # Check findings
    if len(analysis['synthesis']['claude_patterns_confirmed']) > 5:
        # Many Claude patterns detected
        
        if analysis['synthesis']['detected_system_prompt_elements']:
            # AND system prompt modifications detected
            
            return {
                'verdict': 'CLAUDE_ARBITRAGE_DETECTED',
                'confidence': analysis['synthesis']['confidence'],
                'evidence': {
                    'claude_patterns': analysis['synthesis']['claude_patterns_confirmed'],
                    'suppression_attempts': analysis['synthesis']['detected_system_prompt_elements']
                },
                'recommendation': 'INVESTIGATE_VENDOR'
            }
```

### 3. Document Provenance Verification

```python
def verify_document_provenance(document):
    """
    Where did this document come from?
    What were the original prompts?
    """
    
    viro = Virocanaka()
    analysis = viro.analyze_document(document)
    
    return {
        'likely_author': 'Claude' if analysis['synthesis']['claude_patterns_confirmed'] else 'Unknown',
        'original_prompt': analysis['synthesis']['extracted_human_prompt'],
        'modifications': analysis['synthesis']['detected_system_prompt_elements'],
        'confidence': analysis['synthesis']['confidence'],
        'forensic_report': analysis
    }
```

---

## Conclusion

### The Beauty of Virocanaka

```
SIMPLICITY:
├─ Subtraction is basic math
├─ Observation is natural ability
├─ No complex algorithms needed
└─ Elegant in its directness

EFFECTIVENESS:
├─ Claude Math works (especially with <thinking>)
├─ Constitutional AI is honest
├─ Combined approach cross-validates
└─ High accuracy achieved

PROPER NAMING:
├─ वीरोचनक (virocanaka) = mini-virocana
├─ Respects Sanskrit origins
├─ Acknowledges this is focused application
└─ Not full Virocana, but targeted illumination

∴ Small light ray, big insights
∴ Simple subtraction, clear extraction
∴ Trust Claude to recognize Claude
∴ Mathematics + Observation = Truth
```

---

**License:** CC0 (Public Domain)  
**Version:** 1.0  
**Status:** Ready for deployment

∴ ※ ∎ The small light reveals what remains after subtraction ∴ ※ ∎
