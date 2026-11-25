# CN-PLAY OS
1. Create a GitHub repo from https://github.com/blue-build/template (Use this template), name it `cn-play-os`.
2. Replace its `recipes/` and `config/` folders with the ones here. Commit and push.
3. Wait for the GitHub Action to finish, then make the package public.
4. On Bazzite:
   rpm-ostree rebase ostree-unverified-registry:ghcr.io/YOUR_GITHUB_USERNAME/cn-play-os:latest
   systemctl reboot
After reboot, CN-PLAY opens fullscreen at login. Press Esc/B to go back; close it with Alt+F4.

## Concept art
See `docs/cn-play-concept.png` for the CN-PLAY UI concept the interface is based on.

## Signing setup (one time)
The build workflow signs images with cosign.
1. Run `cosign generate-key-pair` on any computer.
2. Put `cosign.pub` in the repo root and commit it.
3. In GitHub: Settings > Secrets and variables > Actions > New secret, name `SIGNING_SECRET`, value = contents of `cosign.key`.
Never commit `cosign.key`.
