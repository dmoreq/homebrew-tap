# dmoreq/homebrew-tap

Homebrew formulae for [dmoreq](https://github.com/dmoreq) tools. Each formula installs the prebuilt binary from the project's GitHub Releases, and the project's Release workflow updates this tap on every tag.

```bash
brew trust dmoreq/tap               # Homebrew 7 and later: trust a third-party tap once
brew install dmoreq/tap/eg          # engram: offline code graph and memory for AI coding agents
brew install dmoreq/tap/eg-judge    # engram-judge: offline semantic judge for duplicate code
```

| Formula | Project | Binary | Platforms |
|---|---|---|---|
| `eg` | [engram](https://github.com/dmoreq/engram) | `eg` | macOS arm64/Intel, Linux x86_64 (glibc >= 2.39) |
| `eg-judge` | [engram-judge](https://github.com/dmoreq/engram-judge) | `eg-judge` | macOS arm64/Intel, Linux x86_64 (glibc >= 2.39) |

On Homebrew earlier than 7, `brew trust` does not exist; skip that line. Homebrew core also has unrelated formulae named `eg` and `engram`; always use the full `dmoreq/tap/<formula>` name.
