# Homebrew Tap for Between Marks

Install any of the 10 native [Between Marks](https://betweenmarks.com) macOS apps via Homebrew Cask (macOS 15 Sequoia or later, Apple Developer ID signed and notarized).

```bash
brew tap nicolas-gavrilenko/tap
```

## Available Casks

| App | Status | Description | Install Command | Website |
|---|---|---|---|---|
| **Consort** | Launched | True stereo for any two speakers | `brew install --cask nicolas-gavrilenko/tap/consort` | [consortaudio.com](https://consortaudio.com) |
| **Copyroll** | Free Forever | Clipboard history right at your cursor | `brew install --cask nicolas-gavrilenko/tap/copyroll` | [copyroll.app](https://copyroll.app) |
| **Dampen** | Public Beta | Quiet memory, CPU, and battery care for Mac | `brew install --cask nicolas-gavrilenko/tap/dampen` | [dampen.app](https://dampen.app) |
| **Elapse** | Public Beta | Save conversations you forgot to record (+ local MCP) | `brew install --cask nicolas-gavrilenko/tap/elapse` | [getelapse.app](https://getelapse.app) |
| **Firmclick** | Free Forever | Make Force Click do what you actually want | `brew install --cask nicolas-gavrilenko/tap/firmclick` | [firmclick.app](https://firmclick.app) |
| **Keystem** | Free Forever | Your Mac text replacements everywhere, even in Figma | `brew install --cask nicolas-gavrilenko/tap/keystem` | [keystem.app](https://keystem.app) |
| **Linehint** | Public Beta | Inline suggestions right at your cursor | `brew install --cask nicolas-gavrilenko/tap/linehint` | [linehint.app](https://linehint.app) |
| **Sayplace** | Public Beta | Speak once, text lands right at your cursor | `brew install --cask nicolas-gavrilenko/tap/sayplace` | [sayplace.app](https://sayplace.app) |
| **Spotstep** | Free Forever | Interactive visual walkthroughs lit right on your screen (+ local MCP) | `brew install --cask nicolas-gavrilenko/tap/spotstep` | [spotstep.app](https://spotstep.app) |
| **Toprail** | Public Beta | Select text anywhere and act in one floating bar | `brew install --cask nicolas-gavrilenko/tap/toprail` | [toprail.app](https://toprail.app) |

## Updating & Uninstalling

All apps support built-in Sparkle 2 updates (`auto_updates true`). You can also manage them via Homebrew:

```bash
brew upgrade --cask nicolas-gavrilenko/tap/<app>
brew uninstall --cask nicolas-gavrilenko/tap/<app>
```

## Links & Community

- Studio & Roadmap: [betweenmarks.com](https://betweenmarks.com) · [betweenmarks.com/roadmap](https://betweenmarks.com/roadmap)
- Community Hub & Beta Feedback: [nicolas-gavrilenko/between-marks](https://github.com/nicolas-gavrilenko/between-marks)
- Spotstep MCP Server Docs: [nicolas-gavrilenko/spotstep-mcp](https://github.com/nicolas-gavrilenko/spotstep-mcp)
- Elapse MCP Server Docs: [nicolas-gavrilenko/elapse-mcp](https://github.com/nicolas-gavrilenko/elapse-mcp)
