# BT3 Tag Team + Real Power Scale — native PC source

This branch contains the Tenkaichi3Decomp-based v0.4.1 port. The older `tagteam-native` branch retains the previous BT3-Recomp implementation; do not mix their installers or data.

- Windows installer and instructions: https://github.com/Pyrosea98/BT3-TagTeam-Native/releases
- Engine upstream: https://github.com/z3xox/Tenkaichi3Decomp
- Original Tag Team mod: https://github.com/tehmufti/Budokai-Tenkaichi-3-Tag-Team-Mod-PCSX2-
- Power Scale: LetsPlayBt3; special thanks to RidJuampa for helping me understand the code: https://www.youtube.com/@RidJuampa

Includes the current native gameplay, fusion/defusion/revival, CPU behavior, team input, assists and clash QTE, HUD/menu/localization and startup-credit implementations. The installer repository owns disc import, normal/2x map selection, save/settings seeding and Windows packaging. Android packaging is separate and maintained by Claude.

See `README.upstream.md`, `docs/port/README.md`, `port/release/Dockerfile` and `port/release/inside.sh` for the engine build. Supply your own supported game data for runtime tests. No ISO, BIOS, AFS archives or extracted game data is included in this source tree. Release binaries fetch game data from the user's authenticated import.

Preserve the AGPL-3.0 license and all upstream notices. The installer includes attribution and component licenses. See `SOURCE_REVISION.json` for the exact upstream base and modified-source manifest.

## Mega Roster (fork)

Branch `feature/mega-roster-b8-b25`, based on `v0.5.alpha.esencia.nightly-20261211`. It adds the Beta 8 / Beta 2.5 / Multiverse Tribute / Super Expansion / What-If roster (600+ fighter and form IDs), form exhaustion, the Very Hard CPU, per-character mechanics, and many fixes. Guides (Spanish) are in [`docs/guia/`](docs/guia/00_indice.md). Per-round integration notes are in [`docs/guia/04_cambios_frente_al_original.md`](docs/guia/04_cambios_frente_al_original.md).

The models, portraits and animations of the added characters come from the community mods' ISOs and are **not** in this repository. They ship separately as the *BT3-Assets-MegaRoster* pack (`tools/install_assets.py --check / --parts mod,beta25`). Without it the added characters fall back to stock or donor models.

**HD textures.** PCSX2 texture packs for SLUS-21678 work as they are. Recommended: Angel06's *Tenkaichi 3 HD* (textures by Sal9im, optimization by Angel06oficial), downloaded from https://angel06a.github.io/BT4-HD/ and not redistributed here. Install it with `python scripts/install_texture_pack.py <pack.zip> <game folder>`. Textures the pack lacks (the added fighters, now and in the future) are made HD automatically: install the upscaler once with `python scripts/install_upscaler.py <game folder>` (Real-ESRGAN, downloaded from its official release). The game saves those fighters' textures while playing and upscales them 4x in the background when it closes. From the next start they load from `textures/AutoHD`. To do the whole roster at once without playing, `scripts/roster_hd/make_roster_hd.sh <game folder>` (WSL) computes the names of every texture the pack lacks through the port's own GS emulation and upscales them into `textures/RosterHD`. See [`docs/guia/06_texturas_hd.md`](docs/guia/06_texturas_hd.md).
