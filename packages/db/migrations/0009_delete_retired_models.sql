-- Retired models leave the catalog: Codex with ChatGPT sign-in retired
-- gpt-5.2 and gpt-5.3-codex, dropped gpt-5.4, gpt-5.4-mini and gpt-5.5, and
-- codex-latest is no longer in the Codex catalog; Anthropic retired
-- claude-sonnet-4-5 (anthropic.com/news/model-deprecations). The seed file
-- no longer inserts them, so they stay gone on fresh installs and resets;
-- this removes the rows existing installs already seeded.
DELETE FROM public.models
WHERE id IN (
  'codex:gpt-5.2',
  'codex:gpt-5.3-codex',
  'codex:codex-latest',
  'anthropic:claude-sonnet-4-5',
  'anthropic:claude-sonnet-4-5-20250929'
);
