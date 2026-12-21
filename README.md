# chromium.bootc

Fedora IoT bootc base image with Chromium installed. It exists so that
bootc host images which need a browser build FROM a base that already
carries the Chromium layer.

- Source of truth: this GitLab project. It is push-mirrored to
  `github.com/lanark-house/chromium.bootc`.
- Builds run in GitHub Actions on native arm64 runners and publish to
  `ghcr.io/lanark-house/chromium.bootc` (tags: `latest`, `45`).
