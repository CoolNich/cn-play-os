# CN-PLAY OS

CN-PLAY is a custom x86_64 Bazzite image with a controller-friendly console
interface. The image is built from `ghcr.io/ublue-os/bazzite:stable`.

## Build and install

1. Use this repository, or create a repository from https://github.com/blue-build/template.
2. If starting from the template, copy `recipes/`, `config/`, and `.github/workflows/build-iso.yml` from this project. Keep the BlueBuild `build.yml` workflow.
3. Commit and push the changes.
4. Wait for the **bluebuild** GitHub Action to publish the `cn-play` image to GHCR.
5. Make the `cn-play` package public if you want to install it without authenticating to GHCR.
6. On an existing Bazzite system, rebase to the image:
   ```bash
   rpm-ostree rebase ostree-unverified-registry:ghcr.io/YOUR_GITHUB_USERNAME/cn-play:latest
   systemctl reboot
   ```
   CN-PLAY opens fullscreen at login. Press Esc/B to go back; close it with Alt+F4.

## Create a bootable installer ISO

The **Build Installer ISO** workflow uses [Titanoboa](https://github.com/ublue-os/titanoboa)
to create a standard x86_64 live installer from the published Bazzite-based image.
It runs automatically after a successful `bluebuild` run on the default branch.
To start it manually, open **Actions → Build Installer ISO → Run workflow**.

Download `cn-play-live-x86_64.iso` and its `-CHECKSUM` file from the workflow run's
artifacts. Write the ISO to a USB drive, boot the target PC from it, and follow
the installer. The ISO is a build artifact, not a prebuilt file in this repository.
Images and ISOs are currently unsigned; the checksum detects download errors
but does not verify who produced the ISO.

## Concept art
See `docs/cn-play-concept.png` for the CN-PLAY UI concept the interface is based on.
