use rustler::{Encoder, Env, Error as RustlerError, NifStruct, Term};
use serde::{Deserialize, Serialize};
use sha2::{Digest, Sha256};

// Re-export markdown-ld types
use mld_core::{MarkdownParser, parse_attr_object};

mod atoms {
    rustler::atoms! {
        ok,
        error,
        nil,
    }
}

/// Parse markdown document and extract structure
#[rustler::nif]
fn parse_markdown(content: String) -> Result<MarkdownDocument, RustlerError> {
    let parser = MarkdownParser::new();

    match parser.parse(&content) {
        Ok(doc) => {
            let md_doc = MarkdownDocument {
                shebang: doc.shebang,
                frontmatter: doc.frontmatter.map(|fm| serde_json::to_string(&fm.metadata).ok()).flatten(),
                headings: doc.headings.iter().map(|h| Heading {
                    level: h.level as usize,
                    text: h.text.clone(),
                    id: h.attributes.as_ref().and_then(|a| a.id.clone()),
                }).collect(),
                code_blocks: doc.code_blocks.iter().map(|cb| CodeBlock {
                    language: cb.language.clone(),
                    content: cb.content.clone(),
                    line: cb.line,
                }).collect(),
                links: doc.links.iter().map(|l| Link {
                    text: l.text.clone(),
                    url: l.url.clone(),
                    title: l.title.clone(),
                }).collect(),
            };

            Ok(md_doc)
        },
        Err(e) => Err(RustlerError::Term(Box::new(format!("Parse error: {:?}", e)))),
    }
}

/// Parse attribute object (SPEC §14)
#[rustler::nif]
fn parse_attributes(attr_str: String) -> Result<AttributeObject, RustlerError> {
    match parse_attr_object(&attr_str, None) {
        Ok(attr_obj) => {
            Ok(AttributeObject {
                id: attr_obj.id,
                types: attr_obj.type_.unwrap_or_default(),
                context: attr_obj.context.map(|v| serde_json::to_string(&v).ok()).flatten(),
                properties: attr_obj.properties.iter()
                    .map(|(k, v)| (k.clone(), format!("{:?}", v)))
                    .collect(),
            })
        },
        Err(e) => Err(RustlerError::Term(Box::new(format!("Attribute parse error: {:?}", e)))),
    }
}

/// Content-addressed storage: hash content with SHA-256
#[rustler::nif]
fn hash_content(content: String) -> String {
    let mut hasher = Sha256::new();
    hasher.update(content.as_bytes());
    let result = hasher.finalize();
    hex::encode(result)
}

/// Fast semantic vector similarity (cosine similarity)
#[rustler::nif]
fn vector_similarity(v1: Vec<f64>, v2: Vec<f64>) -> Result<f64, RustlerError> {
    if v1.len() != v2.len() {
        return Err(RustlerError::Term(Box::new("Vectors must have same length")));
    }

    if v1.is_empty() {
        return Ok(0.0);
    }

    let dot_product: f64 = v1.iter().zip(v2.iter()).map(|(a, b)| a * b).sum();
    let mag1: f64 = v1.iter().map(|x| x * x).sum::<f64>().sqrt();
    let mag2: f64 = v2.iter().map(|x| x * x).sum::<f64>().sqrt();

    if mag1 == 0.0 || mag2 == 0.0 {
        Ok(0.0)
    } else {
        Ok(dot_product / (mag1 * mag2))
    }
}

/// Build merkle root from multiple hashes
#[rustler::nif]
fn build_merkle_root(hashes: Vec<String>) -> Result<String, RustlerError> {
    if hashes.is_empty() {
        return Ok("e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855".to_string());
    }

    let mut current_level: Vec<Vec<u8>> = hashes
        .iter()
        .filter_map(|h| hex::decode(h).ok())
        .collect();

    while current_level.len() > 1 {
        let mut next_level = Vec::new();

        for chunk in current_level.chunks(2) {
            let mut hasher = Sha256::new();
            hasher.update(&chunk[0]);
            if chunk.len() > 1 {
                hasher.update(&chunk[1]);
            }
            next_level.push(hasher.finalize().to_vec());
        }

        current_level = next_level;
    }

    Ok(hex::encode(&current_level[0]))
}

/// Fast pattern matching: find all occurrences of pattern in text
#[rustler::nif]
fn pattern_matches(text: String, pattern: String, case_sensitive: bool) -> Vec<PatternMatch> {
    let search_text = if case_sensitive {
        text.clone()
    } else {
        text.to_lowercase()
    };

    let search_pattern = if case_sensitive {
        pattern.clone()
    } else {
        pattern.to_lowercase()
    };

    let mut matches = Vec::new();
    let mut start = 0;

    while let Some(pos) = search_text[start..].find(&search_pattern) {
        let actual_pos = start + pos;
        matches.push(PatternMatch {
            position: actual_pos,
            length: pattern.len(),
            context_before: text[actual_pos.saturating_sub(20)..actual_pos].to_string(),
            matched: text[actual_pos..actual_pos + pattern.len()].to_string(),
            context_after: text[(actual_pos + pattern.len())..
                std::cmp::min(actual_pos + pattern.len() + 20, text.len())].to_string(),
        });
        start = actual_pos + 1;
    }

    matches
}

/// Batch hash multiple contents (for CAS bulk operations)
#[rustler::nif]
fn batch_hash(contents: Vec<String>) -> Vec<String> {
    contents.iter().map(|content| {
        let mut hasher = Sha256::new();
        hasher.update(content.as_bytes());
        hex::encode(hasher.finalize())
    }).collect()
}

/// Calculate semantic distance in N-dimensional space
#[rustler::nif]
fn semantic_distance(coords1: Vec<f64>, coords2: Vec<f64>, weights: Vec<f64>) -> Result<f64, RustlerError> {
    if coords1.len() != coords2.len() || coords1.len() != weights.len() {
        return Err(RustlerError::Term(Box::new("Coordinate and weight vectors must have same length")));
    }

    let weighted_squared_diff: f64 = coords1.iter()
        .zip(coords2.iter())
        .zip(weights.iter())
        .map(|((c1, c2), w)| {
            let diff = c1 - c2;
            diff * diff * w
        })
        .sum();

    Ok(weighted_squared_diff.sqrt())
}

// Structs for Elixir interop

#[derive(Debug, NifStruct, Serialize, Deserialize)]
#[module = "StatecraftNative.MarkdownDocument"]
struct MarkdownDocument {
    shebang: Option<String>,
    frontmatter: Option<String>,
    headings: Vec<Heading>,
    code_blocks: Vec<CodeBlock>,
    links: Vec<Link>,
}

#[derive(Debug, NifStruct, Serialize, Deserialize)]
#[module = "StatecraftNative.Heading"]
struct Heading {
    level: usize,
    text: String,
    id: Option<String>,
}

#[derive(Debug, NifStruct, Serialize, Deserialize)]
#[module = "StatecraftNative.CodeBlock"]
struct CodeBlock {
    language: Option<String>,
    content: String,
    line: usize,
}

#[derive(Debug, NifStruct, Serialize, Deserialize)]
#[module = "StatecraftNative.AttributeObject"]
struct AttributeObject {
    id: Option<String>,
    types: Vec<String>,
    context: Option<String>,
    properties: std::collections::HashMap<String, String>,
}

#[derive(Debug, NifStruct, Serialize, Deserialize)]
#[module = "StatecraftNative.Link"]
struct Link {
    text: String,
    url: String,
    title: Option<String>,
}

#[derive(Debug, NifStruct, Serialize, Deserialize)]
#[module = "StatecraftNative.PatternMatch"]
struct PatternMatch {
    position: usize,
    length: usize,
    context_before: String,
    matched: String,
    context_after: String,
}

rustler::init!("Elixir.StatecraftNative");
