# Olef Homebrew tap

Olef CLI for Android (`olef`) connects coding agents to Android apps, emulators and devices:

```sh
brew install olef-dev/tap/olef
```

It talks to devices through Android Platform Tools (`adb`). If you don't have it on macOS:

```sh
brew install --cask android-platform-tools
```

On Linux, install your distribution's package: `adb` on Debian and Ubuntu, `android-tools` on Fedora and Arch.
Then run `olef doctor`.

Olef Cloud CLI (`ocloud`) runs agents in cloud workspaces. It doesn't need `olef` or `adb`:

```sh
brew install olef-dev/tap/ocloud
ocloud login
```

Upgrade later with `brew upgrade olef` or `brew upgrade ocloud`.

ShadowDroid is now Olef. If you installed it from this tap, `brew upgrade` moves you to `olef`.

Releases: [olef](https://github.com/olef-dev/olef/releases) · [ocloud](https://github.com/olef-dev/ocloud/releases)
