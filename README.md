# Homebrew tap for AEL

Install [AEL](https://github.com/0xff-ai/ael) on macOS or glibc Linux (Apple Silicon, ARM64 or x86-64).

```sh
brew install 0xff-ai/tap/ael
ael --version
```

Run `ael setup` inside your Git repository. Upgrade with `brew upgrade 0xff-ai/tap/ael`.

The [publish workflow](https://github.com/0xff-ai/homebrew-tap/actions/workflows/publish.yml)
checks the latest stable AEL release hourly. Run it manually to sync immediately
or re-enable it if GitHub pauses scheduled runs after 60 days of inactivity.
