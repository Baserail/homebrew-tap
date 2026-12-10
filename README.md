# Baserail Homebrew tap

```bash
brew install baserail/tap/brctl
```

`brctl` is Baserail's command-line tool: managed PostgreSQL and object
storage from your terminal, scripts and CI. Documentation:
<https://baserail.dev/docs/cli>. Source and releases:
<https://github.com/Baserail/cli>.

This tap's `Formula/brctl.rb` is updated on each `brctl` release
(manually for v0.1.0; GoReleaser in Baserail/cli can maintain it
automatically once a `HOMEBREW_TAP_GITHUB_TOKEN` secret is configured
there).
