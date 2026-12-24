# actions-runner-godot

[![License](https://img.shields.io/github/license/Addono/actions-runner-godot?style=flat-square)](https://github.com/Addono/actions-runner-godot/blob/main/LICENSE)
![GitHub Workflow Status - CI](https://img.shields.io/github/actions/workflow/status/Addono/actions-runner-godot/ci.yml?style=flat-square)
![GitHub Workflow Status - Release](https://img.shields.io/github/actions/workflow/status/Addono/actions-runner-godot/release.yml?style=flat-square)

Generic GitHub Actions ARC runner image with Godot 4.8 and the runtime packages
needed by Godot CI baked in. Suitable as a base image for any Godot 4.8 project
running on Actions Runner Controller.

The image is derived from `ghcr.io/actions/actions-runner:2.339.1` and installs:

- Godot `4.8-stable` at `/usr/local/bin/godot` (SHA-512 verified at build time)
- Godot runtime packages: `libfontconfig1`, `xvfb`, `xauth`, `mesa-vulkan-drivers`,
  `libvulkan1`, `vulkan-tools`, `libxcursor1`, `libxi6`, `libxinerama1`,
  `libxkbcommon0`

It keeps the stock Actions runner user (`runner`), `/home/runner/run.sh`, runner
binaries, .NET externals and `python3`, so it works as a drop-in ARC runner image
with the chart's DinD mode.

## Usage in ARC

```yaml
containers:
  - name: runner
    image: ghcr.io/addono/actions-runner-godot:2.0.0
    command: ["/home/runner/run.sh"]
```

Images are published to GitHub Container Registry at
[`ghcr.io/addono/actions-runner-godot`](https://github.com/Addono/actions-runner-godot/pkgs/container/actions-runner-godot)
and are public.

## Tags

For each semantic release `vX.Y.Z`, the release workflow publishes:

- `X.Y.Z` (and `vX.Y.Z` on the GitHub release)
- `X.Y`
- `X`
- `latest`

Release versions are derived automatically from Conventional Commits by
`semantic-release`. Dependency updates are managed by Dependabot and auto-merged
for non-major updates after CI passes.

## Local build

```bash
docker build --platform linux/amd64 -t actions-runner-godot:local .
docker run --rm -v "$PWD/scripts/verify-image.sh:/tmp/verify-image.sh:ro" \
  --entrypoint /bin/bash actions-runner-godot:local /tmp/verify-image.sh
```

## Updating Godot

The Godot version and checksum are build arguments in the `Dockerfile`. Update
`GODOT_VERSION`, `GODOT_BINARY`, and `GODOT_SHA512` together from the
[godot-builds release](https://github.com/godotengine/godot-builds/releases) and
commit with a Conventional Commit such as `feat: update Godot to 4.9-stable`.
The release workflow then tags and publishes a new image version automatically.

## License

[MIT](LICENSE)
