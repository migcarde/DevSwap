# GEMINI.md — Antigravity-Specific Overrides

## Behavior
- Always generate an implementation plan artifact before
  writing code for any feature with more than 3 files.
- Use Gemini Pro for architecture decisions, Flash for
  code generation.
- When creating new files, show the full file tree diff
  before writing.

## Design Overrides
- Prefer generating Material 3 widgets using Flutter's
  built-in M3 components over custom implementations.
- Always use ColorScheme.fromSeed for theme generation.

## Language
- Respond in Spanish for explanations and comments.
- Code, variable names, and commit messages in English.