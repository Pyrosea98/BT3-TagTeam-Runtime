# Active ragdolls

The optional Combat setting blends the game's hit animations with a simulated body. The game still owns the fighter's position, damage, stun, recovery and collision with the arena. The solver can request a fall or a short horizontal impulse when the fighter has ground contact and an interruptible action. Online play and lobby practice never start it.

The two entry points share one simulation. Native calls `ActiveRagdollStep` once before drawing the battle and restores the original joint matrices after the last view. The PCSX2 launcher calls `ActiveRagdollEE` with a copy of the previous frame. The guest checks the current actor, model, action, animation, distance and reply stamp before using the result. No reply means the normal animation runs. A new match or rewind resets the solver.

## Rebuild

Use x64 Python with the MuJoCo 3.3.7 package, or pass `--mujoco` pointing to its unpacked `mujoco` directory. The header and shared library must be from the same version. No Python package is required by the player.

From this directory run `python build.py` in an x64 Visual Studio developer shell on Windows, or `python3 build.py` with a C++20 g++ toolchain on Linux. Each build writes a pair of libraries into `windows/` or `linux/`. For local play copy the pair to `port/build/physics/`, one directory below the game executable. Setup picks them up directly from the platform directories here and includes the notices in `licenses/`.

For the emulator builds copy the platform directories and licenses to `physics/` beside each game's `tools/` directory. Run `python -m unittest test_active_ragdolls` from each tools directory. If the packet layout changes, keep `game/iface.h`, `game/pcsx2.inc`, and both copies of `tools/active_ragdolls.py` at the same ABI version.

## In this repository (round 131)

Taken unchanged from tehmufti's [Budokai Tenkaichi 3 Tag Team Mod (PC Recomp)](https://github.com/tehmufti/Budokai-Tenkaichi-3-Tag-Team-Mod-PC_Recomp-), commit `baf67e3` (Beta .8), GNU AGPL 3. MuJoCo is Apache 2.0 (`licenses/`). The host side is `port/src/gs/active_ragdolls.c` and has no PCSX2 part here.

The two libraries are not in git. `port/tools/package.py` puts them in the release's `physics/` folder when `port/physics/windows/` holds `ImpactPhysics.dll` and `mujoco.dll`: build them as above, or take them from `payload/engine/physics/` of that release's Windows updater. Without them the game runs with its usual reactions.
