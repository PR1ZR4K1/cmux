# Trying the PR1ZR4K1 cmux customization branch

This branch contains source-code changes only. It does **not** include anyone's
`~/.config/cmux/cmux.json`, terminal theme, shortcuts, credentials, or accounts.

## Quick start

Prerequisites:

- macOS with full Xcode installed and opened once
- Homebrew
- Git and an internet connection for submodules and Swift packages

Clone the branch, then run the helper with a personal tag. The tag gives every
developer a separate Debug app, bundle identity, and socket, so multiple local
cmux builds do not collide.

```zsh
git clone --branch local/branch-subtitles https://github.com/PR1ZR4K1/cmux.git cmux-pr1zr4k1 && cd cmux-pr1zr4k1 && ./scripts/try-pr1zr4k1-cmux.sh <your-name>
```

Example: `./scripts/try-pr1zr4k1-cmux.sh alex` launches **cmux DEV alex**.
Use that debug app for testing; it does not replace `/Applications/cmux.app`.

## Included changes

- Branch name as the default workspace subtitle.
- Terminal, browser, and tracked coding-agent surface counters per workspace.
- Codex agent surfaces count as both terminal and coding-agent surfaces.
- Group-anchor names in `Cmd-P` match their renamed sidebar group names.
- Workspace rows stay compact: agent lifecycle state remains visible, while
  inline conversation and notification-body previews are omitted.

## Optional: Codex tracking

To show the coding-agent counter for manually launched Codex sessions, install
cmux's Codex hooks once, then restart any already-running Codex session:

```zsh
cmux hooks setup --agent codex --yes
```

This deliberately writes only Codex integration files under `~/.codex`; it is
not performed by the setup helper.

## Common build issues

### `zig` is missing or the version is incompatible

```zsh
brew install zig && zig version
```

Run the helper again afterward.

### `rustup` is missing

The Diff Sidecar uses Rust. On Apple Silicon, Homebrew's `rustup` is keg-only;
the branch's setup scripts include its Homebrew path automatically.

```zsh
brew install rustup && rustup toolchain install stable
```

### Xcode reports that Metal tools are unavailable

Install the Xcode Metal component, then retry:

```zsh
xcodebuild -downloadComponent MetalToolchain && xcodebuild -runFirstLaunch
```

### Ghostty/libpng fetch fails or a download is truncated

This is usually a transient network/cache failure. Keep the default Zig cache
paths created by the helper and retry the same command. Do not delete the cache
unless you deliberately want a fresh dependency download.

```zsh
cd cmux-pr1zr4k1 && ./scripts/try-pr1zr4k1-cmux.sh <your-name>
```

### The build appears to stop when the Mac locks or sleeps

Locking is normally fine, but sleep can pause build/network work. Keep the Mac
awake until the first setup/build completes. Wi-Fi loss can also interrupt
dependency downloads; reconnect and rerun the helper.

### The old app opens instead of the new build

Launch the tagged app named **cmux DEV `<your-name>`**, not `/Applications/cmux.app`.
The helper's final output prints the exact app path.

## Updating later

```zsh
cd cmux-pr1zr4k1 && git pull --ff-only && ./scripts/try-pr1zr4k1-cmux.sh <your-name>
```
