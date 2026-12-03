# CN-PLAY OS

CN-PLAY is a custom x86_64 Fedora Workstation bootc image with a
controller-friendly console interface. The image is built from
`quay.io/fedora/fedora-bootc:45`.

## Build and install

1. Use this repository, or create a repository from https://github.com/blue-build/template.
2. If starting from the template, copy `recipes/`, `config/`, `iso/`, and `.github/workflows/build-iso.yml` from this project. Keep the BlueBuild `build.yml` workflow.
3. Commit and push the changes.
4. Wait for the **bluebuild** GitHub Action to publish the `cn-play` image to GHCR.
5. Make the `cn-play` package public if you want to switch to it or receive updates without authenticating to GHCR. The installer ISO embeds the image payload.
6. On an existing bootc system, switch to the image:
   ```bash
   sudo bootc switch ghcr.io/YOUR_GITHUB_USERNAME/cn-play:latest
   sudo systemctl reboot
   ```
   CN-PLAY opens fullscreen at login. Press Esc/B to go back; close it with Alt+F4.

## Create a bootable installer ISO

The **Build Installer ISO** workflow uses
[Titanoboa](https://github.com/ublue-os/titanoboa) to create an x86_64 Fedora
Anaconda installer ISO from the custom image.
It runs automatically after a successful `bluebuild` run on the default branch.
To start it manually, open **Actions → Build Installer ISO → Run workflow**.

Download `cn-play-fedora-workstation-x86_64.iso` and its `-CHECKSUM` file from
the workflow run's artifacts. The ISO is a build artifact, not a prebuilt file
in this repository. An internet connection and a public `cn-play` GHCR package
are required during installation so Anaconda can fetch the image.
Images and ISOs are currently unsigned; the checksum detects download errors
but does not verify who produced the ISO.

To publish a built ISO in the repository, run **Actions → Publish Installer
ISO Release → Run workflow**, providing the successful build run ID and a
release tag. The workflow splits the ISO into two release assets because
GitHub limits each release asset to under 2 GiB. Download both parts and follow
the release's `REASSEMBLE.txt` instructions, then verify the ISO checksum.

## Concept art
See `docs/cn-play-concept.png` for the CN-PLAY UI concept the interface is based on.
