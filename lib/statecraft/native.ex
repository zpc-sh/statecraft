defmodule StatecraftNative do
  @moduledoc """
  Native Rust implementations for high-performance operations.

  Wraps:
  - markdown-ld parser (mld-core)
  - Content-addressed storage (CAS)
  - Semantic vector operations
  - Pattern matching
  - Merkle tree building

  All heavy computation happens in Rust for maximum performance.
  """

  use Rustler, otp_app: :statecraft, crate: "statecraft_native"

  # Markdown parsing

  @doc """
  Parse markdown document and extract structure.

  Returns a MarkdownDocument struct with:
  - shebang
  - frontmatter
  - headings
  - code_blocks
  - links

  ## Example

      iex> StatecraftNative.parse_markdown("# Hello\\n\\n```elixir\\nIO.puts \\"hi\\"\\n```")
      %StatecraftNative.MarkdownDocument{...}
  """
  def parse_markdown(_content), do: :erlang.nif_error(:nif_not_loaded)

  @doc """
  Parse attribute object string (SPEC §14).

  Supports markdown-ld attribute mini-grammar.

  ## Example

      iex> StatecraftNative.parse_attributes("{.class #id key=value}")
      [{:class, "class"}, {:id, "id"}, {"key", "value"}]
  """
  def parse_attributes(_attr_str), do: :erlang.nif_error(:nif_not_loaded)

  # Content-addressed storage

  @doc """
  Hash content with SHA-256 for content-addressed storage.

  Returns hex-encoded hash string.

  ## Example

      iex> StatecraftNative.hash_content("Hello World")
      "a591a6d40bf420404a011733cfb7b190d62c65bf0bcda32b57b277d9ad9f146e"
  """
  def hash_content(_content), do: :erlang.nif_error(:nif_not_loaded)

  @doc """
  Batch hash multiple contents.

  Faster than calling hash_content/1 in a loop.

  ## Example

      iex> StatecraftNative.batch_hash(["content1", "content2", "content3"])
      ["hash1", "hash2", "hash3"]
  """
  def batch_hash(_contents), do: :erlang.nif_error(:nif_not_loaded)

  @doc """
  Build merkle root from list of hashes.

  Constructs merkle tree and returns root hash.

  ## Example

      iex> StatecraftNative.build_merkle_root([hash1, hash2, hash3])
      "merkle_root_hash"
  """
  def build_merkle_root(_hashes), do: :erlang.nif_error(:nif_not_loaded)

  # Semantic operations

  @doc """
  Calculate cosine similarity between two vectors.

  Fast native implementation for semantic matching.

  Returns similarity score 0.0-1.0.

  ## Example

      iex> StatecraftNative.vector_similarity([1.0, 0.5, 0.2], [0.9, 0.6, 0.1])
      0.987...
  """
  def vector_similarity(_v1, _v2), do: :erlang.nif_error(:nif_not_loaded)

  @doc """
  Calculate weighted Euclidean distance in N-dimensional semantic space.

  Used for LMG entity positioning.

  ## Example

      iex> coords1 = [0.5, 0.7, 0.3]
      iex> coords2 = [0.6, 0.8, 0.2]
      iex> weights = [0.4, 0.4, 0.2]
      iex> StatecraftNative.semantic_distance(coords1, coords2, weights)
      0.148...
  """
  def semantic_distance(_coords1, _coords2, _weights), do: :erlang.nif_error(:nif_not_loaded)

  # Pattern matching

  @doc """
  Find all pattern matches in text with context.

  Fast native pattern search.

  Returns list of matches with position, length, and surrounding context.

  ## Example

      iex> StatecraftNative.pattern_matches("hello world hello", "hello", true)
      [
        %{position: 0, length: 5, context_before: "", matched: "hello", context_after: " world hello"},
        %{position: 12, length: 5, context_before: "hello world ", matched: "hello", context_after: ""}
      ]
  """
  def pattern_matches(_text, _pattern, _case_sensitive), do: :erlang.nif_error(:nif_not_loaded)
end

# Define structs that match Rust NifStruct definitions

defmodule StatecraftNative.MarkdownDocument do
  @moduledoc "Parsed markdown document structure"
  defstruct [:shebang, :frontmatter, :headings, :code_blocks, :links]
end

defmodule StatecraftNative.Heading do
  @moduledoc "Markdown heading"
  defstruct [:level, :text, :id]
end

defmodule StatecraftNative.CodeBlock do
  @moduledoc "Code block with language and line number"
  defstruct [:language, :content, :line]
end

defmodule StatecraftNative.AttributeObject do
  @moduledoc "Parsed attribute object"
  defstruct [:id, :types, :context, :properties]
end

defmodule StatecraftNative.Link do
  @moduledoc "Markdown link"
  defstruct [:text, :url, :title]
end

defmodule StatecraftNative.PatternMatch do
  @moduledoc "Pattern match result with context"
  defstruct [:position, :length, :context_before, :matched, :context_after]
end
