# Yundu Tap (`yundu-ai/homebrew-tap`)

> Official Homebrew tap for **[Yundu Agents (`agents.yunduapi.dev`)](https://agents.yunduapi.dev)**.

## How do I install these formulae?

Direct installation (recommended by Homebrew):

```bash
brew install yundu-ai/tap/yundu-daemon
# or short alias once released:
brew install yundu-ai/tap/yundu
```

Or `brew tap yundu-ai/tap` and then `brew install yundu-daemon`.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "yundu-ai/tap"
brew "yundu-daemon"
```

Upgrade or uninstall:

```bash
brew update && brew upgrade yundu-daemon
brew uninstall yundu-daemon
```

## Quickstart

Installing `yundu-daemon` provides the short command **`yundu`** (plus a compatibility symlink `yundu-daemon`) and shell completions for bash, zsh, and fish:

```bash
yundu --version
yundu doctor --offline
yundu auth login
yundu repo add /path/to/local/repo
yundu daemon start
```

> **macOS Gatekeeper note**: v1 prebuilt binaries are not yet Apple-notarized. After verifying the installed version, run `xattr -d com.apple.quarantine "$(brew --prefix)/bin/yundu"` if macOS blocks first launch.

## Maintenance

- `Formula/yundu-daemon.rb` and `Aliases/yundu` are updated automatically by [yundu-ai/yundu-daemon](https://github.com/yundu-ai/yundu-daemon) on every `v*` release (with primary `downloads.yunduapi.dev` URLs, GitHub Releases `mirror` URLs, and verified SHA-256 digests).
- Pull requests and pushes are validated with Homebrew's native `brew style` and `brew audit --strict` (`.github/workflows/tests.yml`).

## Documentation

`brew help`, `man brew`, or check [Homebrew's documentation](https://docs.brew.sh).
