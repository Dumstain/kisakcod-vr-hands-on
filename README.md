![HANDS-ON by Dumstain. Built on KisakCOD VR by jplakon and KisakCOD by SwagSoftware. Free, unofficial fan project. You need your own copy of the game.](docs/banner.jpg)

# HANDS-ON

A hands-on interaction overhaul for **KisakCOD VR**. In 2007 reloading was one key; here it is your hands.

[Léelo en español](README.es.md)

> Unofficial fan project, free, not affiliated with or endorsed by Activision, Infinity Ward or Meta.
> No game files are included and nothing is downloaded for you. You need your own copy of the original 2007 PC game.

## Credits first

- **[KisakCOD VR](https://github.com/jplakon/CallOfDuty4_VR)** by jplakon: the mod this one is built on. Everything that
  makes the campaign playable in VR in the first place is their work.
- **KisakCOD** by SwagSoftware: the engine project under it.
- HANDS-ON, by Dumstain, is a set of changes on top of KisakCOD VR `v0.10.0-beta.19`, under the same licence (GPL-3.0).

If you like it, thank them first. Problems with HANDS-ON belong here, not in their issue tracker.

## What it changes

<img src="docs/reload.jpg" width="49%" alt="Left hand pushing a new magazine into a submachine gun, on the cargo ship"> <img src="docs/gunship.jpg" width="49%" alt="Both hands on the gunner's desk inside the gunship">

**Weapons.** Drop the magazine with A, take a new one from your left hip, push it in, pull the bolt or the slide yourself.
Shotguns take shells one by one and are pumped by hand. Hold A for an automatic reload whenever you prefer it. Rifle on
the shoulder, pistol on the hip, C4 and claymores on the left of your chest. Two-handed weapons are steady and have weight.
The scope no longer disappears and keeps its magnification.

**You.** Full arms and fingers that follow yours. Compass, health and grenades on the left wrist; ammunition next to the
weapon. Vibration for every action. If the game moves you (car, helicopter), your seat stays where you left it.

**Missions.** Death From Above is playable from inside the gunship: switches for the cannons, the thermal view and the
lights, and a stick you hold. Loading screens and the main menu are rooms you stand in, with the film on their screen.
Menus are used by pointing.

**Picture.** The game's own glow is back, each eye has its own sun and flares, distant ground stays sharp.

**Fixes to the base.** A graphics card hang with shadows on, one-frame camera jumps, rainbow colours on models, allies
walking through walls, flashing gaps, bullet marks that flickered in one eye. They are kept apart, one topic
per patch, so that the original project can take them: [`patches/small-fixes`](patches/small-fixes).

Texts appear in English or Spanish, following the language of the game.

## How to play

With the factory buttons of KisakCOD VR on Quest Touch controllers, right-handed:

[![Controls sheet: what each button does, the places on your body you reach for, and the reload by hand in four steps. The table below has the details.](docs/controls.jpg)](docs/controls.jpg)

| To | Do this |
|---|---|
| Reload | **A** drops the magazine. Take a new one from your left hip with the left grip and push it into the weapon. If the weapon was empty, pull its bolt or slide. Hold **A** instead for an automatic reload |
| Load a shotgun | **A** opens it. Take shells from your left hip and push them in one by one |
| Change weapon | Right grip at your right shoulder (rifle) or right hip (pistol), or press **Y** |
| Use C4 | Right grip at the left side of your chest. Left trigger or **A** throws it, right trigger sets it off, **Y** goes back to your weapon |
| Plant a claymore | Take it from the same place, then right trigger |
| Call air support | When a mission gives it: take it from the same place, point at the target, right trigger |
| Throw a grenade | Left grip at your left hip, or at the right hip for flash and smoke. Throw and let go |
| Wear night vision | Left grip at the top of your head, then bring the hand down. Up to take it off |
| Aim | Bring the sights to your eye. A second hand on the weapon steadies it |
| Use the Javelin or the Stinger | Bring the eyepiece, on the box at the left of the tube, to your right eye: the sight opens. Your hand stays to the right of your face. Keep a green square in the middle for about two seconds, until the white cross and **LOCK** stay on, then right trigger |
| Fire from the gunship | Touch the switches on the desk to change cannon, hold the stick to look around, right trigger to fire |

## Install

1. Install the original game from Steam and start its single-player mode once.
2. Install **KisakCOD VR v0.10.0-beta.19** from [its own release page](https://github.com/jplakon/CallOfDuty4_VR/releases/tag/v0.10.0-beta.19).
3. Download the HANDS-ON zip from [this repository's releases](https://github.com/Dumstain/kisakcod-vr-hands-on/releases), unzip it anywhere and run `Install.bat`.

Windows may warn you because the file is not signed: you can read `installer/HandsOn.ps1` first, it is short.

`Install.bat` finds the game, checks that `KisakCOD-sp.exe` is the official one (SHA-256), keeps a copy in
`HANDS-ON-backup`, and applies the change to it with a tool that is already part of Windows. `Uninstall.bat` puts the
official file back. Your saves and settings are not touched.

Updating or repairing KisakCOD VR puts its own file back: run `Install.bat` again afterwards. Each HANDS-ON version is
made for one exact KisakCOD VR version, and its number says which: `beta.19-1`, `beta.19-2`…

## Settings

Everything is on by default. To turn something off, add a line to `VR-User-Settings.bat` in the game folder, for example
`set "KISAK_VR_SHOTGUN_HANDS=0"`. `KISAK_VR_IMPROVEMENTS=0` turns all of it off at once. The full list is in
[SETTINGS.md](SETTINGS.md).

## Known limits

- Campaign only: no multiplayer and no LAN.
- Tested on one PC (RTX 4060 Laptop) with a Quest 3S through Virtual Desktop. Other headsets should work as far as
  KisakCOD VR does, but nobody has tried them yet.
- Played in the headset so far: F.N.G., Crew Expendable, The Coup, Blackout, All Ghillied Up, most of One Shot, One Kill and The
  Bog up to the Javelin. The other missions, the gunship included, have only been opened and tried one by one with a
  simulated headset. The same goes for the new sight of the Javelin and the Stinger.
- Ladders are awkward: climbing takes more effort than it should.
- In One Shot, One Kill the view can dip under the ground for a moment when you pick up MacMillan.
- Earlier builds froze before the intro about once in twenty-five starts. It has not happened in the last hundred, but the
  cause was never found: if it does, end `KisakCOD-sp.exe` in Task Manager and start again.
- The gunship cabin and the loading rooms are my own representation, not a reproduction of a real aircraft.

## Build it yourself

The source is KisakCOD VR at tag `v0.10.0-beta.19` plus the patches in [`patches`](patches), in order. In Git Bash:

```
git clone https://github.com/Dumstain/kisakcod-vr-hands-on
git clone -c core.autocrlf=false --branch v0.10.0-beta.19 https://github.com/jplakon/CallOfDuty4_VR
cd CallOfDuty4_VR
git am ../kisakcod-vr-hands-on/patches/small-fixes/*.patch ../kisakcod-vr-hands-on/patches/overhaul/*.patch
```

`core.autocrlf=false` matters on Windows: without it Git changes the line endings and the patches do not apply. Then follow the
build notes of the original project.

## Licence

GPL-3.0, like KisakCOD VR. The code was written with Claude Code.

The game, its name and its art belong to their owners. If you hold rights over something here, open an issue and it will be
looked at right away.
