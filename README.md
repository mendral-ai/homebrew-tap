# Mendral Homebrew Tap

Official [Homebrew](https://brew.sh) tap for [Mendral CLI](https://github.com/mendral-ai/mendral-cli).

## Install

```bash
brew install mendral-ai/tap/mendral
```

## Update

```bash
brew upgrade mendral
```

## Tap trust

Recent Homebrew versions (since 5.1.15) can require explicit trust for third-party taps (`HOMEBREW_REQUIRE_TAP_TRUST=1`, planned to become the default).
If Homebrew refuses to load the formula or warns about an untrusted tap, run:

```bash
brew trust mendral-ai/tap
```

Or trust only the formula:

```bash
brew trust --formula mendral-ai/tap/mendral
```

## About

This repository contains the Homebrew formula for the Mendral CLI. It is updated automatically on each release.

For CLI documentation, issues, and downloads see [mendral-ai/mendral-cli](https://github.com/mendral-ai/mendral-cli).
