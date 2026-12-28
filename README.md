# player — archived

> **This repository is archived.** The Ister player has been replaced by
> **[Girens](https://github.com/ister-app/girens)**, the application for
> [Ister](https://github.com/ister-app) servers.

Girens runs on Linux, Windows, macOS, Android (also on a television), iPhone and iPad, and in
the browser. It plays Plex and Jellyfin servers as well.

- Install and use it: [ister.app/girens](https://ister.app/girens)
- In the browser: [girens.ister.app](https://girens.ister.app)
- Source and releases: [ister-app/girens](https://github.com/ister-app/girens)

## What this means for an existing installation

- The [Helm chart](https://github.com/ister-app/chart) serves Girens as its website from
  version 3.0 on. The identity provider has to allow how Girens comes back from a login; see
  [the identity provider chapter](https://ister.app/server/identity-provider).
- The image `ghcr.io/ister-app/player` and the releases here stay where they are, but get no
  fixes any more.
- Nothing is carried over from the player to Girens: sign in again there.

The code stays here to read. It is licensed under the GPL, see [LICENSE](LICENSE).
