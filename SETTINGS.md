# Settings · Ajustes

Add lines to `VR-User-Settings.bat` in the game folder (or to `%LOCALAPPDATA%\KisakCOD-VR\VR-User-Settings.bat`, which wins
when both exist), one per setting: `set "KISAK_VR_GLOW=0.5"`. They are read when the game starts. Every on/off setting is
on (`1`) unless you turn it off (`0`).

*Agrega líneas a `VR-User-Settings.bat` en la carpeta del juego, una por ajuste. Se leen al abrir el juego. Todo lo que es
sí o no viene encendido (`1`); con `0` se apaga.*

`KISAK_VR_IMPROVEMENTS=0` turns everything below off at once.

## Recommended, not on by default · Recomendados

| Setting | Value | What it does |
|---|---|---|
| `KISAK_VR_RELOAD_INSERT_MODE` | `contact` | The magazine goes in when it touches the weapon instead of when you let go |
| `KISAK_VR_RELOAD_INSERT_RADIUS` | `9.0` | How near it has to be (3 to 12) |
| `KISAK_VR_WEAPON_POSITION_RESPONSE` | `0.80` | More direct weapon (factory 0.45) |
| `KISAK_VR_WEAPON_ORIENTATION_RESPONSE` | `0.85` | The same for its rotation (factory 0.55) |

## Weapons and hands · Armas y manos

| Setting | Default | What it does |
|---|---|---|
| `KISAK_VR_RELOAD_ASSIST` | 1 | Guided manual reload |
| `KISAK_VR_RELOAD_HOLD_MS` | 700 | Hold A this long for an automatic reload |
| `KISAK_VR_RELOAD_GUIDE` | 1 | Golden guide: 0 never, 1 first reload of each weapon in a mission, 2 always |
| `KISAK_VR_RELOAD_SOUNDS` | 1 | Sound for each step |
| `KISAK_VR_ALL_MAGAZINES` | 1 | A magazine in the hand for every weapon |
| `KISAK_VR_RACK_ACTION` | 1 | Bolts and slides pulled by hand after an empty magazine |
| `KISAK_VR_BOLT_HAND` | 1 | The glove closes on the bolt, with its own vibration |
| `KISAK_VR_SHOTGUN_HANDS` | 1 | Shells one by one, pump by hand |
| `KISAK_VR_HOLSTERS` | 1 | Rifle on the shoulder, pistol on the hip |
| `KISAK_VR_CHEST_POUCH` | 1 | C4 and claymore on the left of the chest |
| `KISAK_VR_LIVE_HANDS` | 1 | Fingers that follow yours |
| `KISAK_VR_FULL_ARMS` | 1 | Sleeves up to the shoulder |
| `KISAK_VR_FIRM_WEAPON` | 1 | Two-handed weapons stay put |
| `KISAK_VR_WEAPON_WEIGHT` | 1.0 | 0 light to 3 heavy |
| `KISAK_VR_WEAPON_RECOIL` | 0.6 | 0 none to 3 |
| `KISAK_VR_SIGHT_AIM` | 1 | Aim by bringing the sights to your eye |
| `KISAK_VR_ADAPTIVE_AIM` | 1 | Slower walk only while aiming |
| `KISAK_VR_AIM_WALK_SPEED` | 0.65 | That walk, from 0.2 to 1 |
| `KISAK_VR_AIM_STEADY` | 1.0 | 0 raw hands to 3 |
| `KISAK_VR_BETTER_SCOPE` | 1 | Telescopic sights that do not disappear |
| `KISAK_VR_SCOPE_ZOOM` | 3.0 | 1.5 to 8 |
| `KISAK_VR_GRENADE_SAFE_HOLD` | 1 | A grenade counts from the moment you let go of it |

## Body, camera and comfort · Cuerpo, cámara y comodidad

| Setting | Default | What it does |
|---|---|---|
| `KISAK_VR_HEAD_ANCHOR` | 1 | Your seat stays in place when the game moves you |
| `KISAK_VR_COMFORT_RING` | 1 | Soft dark edge only while the game moves the camera |
| `KISAK_VR_HAND_HUD` | 1 | Ammunition on the weapon, health, compass and grenades on the wrist |
| `KISAK_VR_HUD_DISTANCE` | 2.0 | Metres to the floating texts, 0 glues them to your face |
| `KISAK_VR_HUD_FOLLOW` | 1 | They follow your head slowly |
| `KISAK_VR_FEEDBACK` | 1 | Vibration for each action |
| `KISAK_VR_WORLD_RUMBLE` | 1.0 | Vibration of explosions and vehicles, 0 to 1.5 |
| `KISAK_VR_POSE_LEAD` | 1.0 | Head and hand prediction. If your hands feel elastic, try 0.5 |

## Screens and missions · Pantallas y misiones

| Setting | Default | What it does |
|---|---|---|
| `KISAK_VR_FIXED_SCREEN` | 1 | Films and menus on a screen that stays in place |
| `KISAK_VR_SCREEN_SIZE` / `_DISTANCE` | 70 / 2.6 | Its size in degrees and distance in metres |
| `KISAK_VR_CINEMA_ROOM` | 2 | Rooms: 0 off, 1 loading films, 2 also the main menu |
| `KISAK_VR_MENU_POINTER` | 1 | Menus used by pointing |
| `KISAK_VR_GUNNER_SCREEN` | 1 | Death From Above on the gunner's screen |
| `KISAK_VR_CABIN_CONTROLS` | 1 | Its switches and stick |
| `KISAK_VR_SCRIPT_COMMANDS` | 1 | Orders of the missions that VR input never sent |
| `KISAK_VR_NPC_PATH_FIX` | 1 | Characters that do not cut through walls |

## Picture · Imagen

| Setting | Default | What it does |
|---|---|---|
| `KISAK_VR_GLOW` | 1.0 | The game's own glow, 0 to 1.5 |
| `KISAK_VR_EYE_EFFECTS` | 1 | Sun and flares for each eye |
| `KISAK_VR_NATURAL_LIGHT` | 1 | No rainbow colours on models |
| `KISAK_VR_SHARP_PICTURE` | 1 | Sharp ground and walls far away |
| `KISAK_VR_PICTURE_SHARPNESS` | 0.0 | Extra edge sharpening, 0 to 1 |
| `KISAK_VR_SKIP_HIDDEN` | 1 | Does not draw the rim the headset never shows |
| `KISAK_VR_DESKTOP_WINDOW` | 1 | A small window on the monitor; it saves the most work |
| `KISAK_VR_FRAME_ID_FIX`, `KISAK_VR_STEADY_CLOCK`, `KISAK_VR_STEADY_CAMERA_YAW` | 1 | Three fixes for camera jumps |

## Recording and log · Grabar y registro

| Setting | Default | What it does |
|---|---|---|
| `KISAK_VR_LOG_THREAD` | 1 | Writes the console log apart, so that a busy disk does not stop the game |
| `KISAK_VR_VIEWER_FEED` | 0 | Hands the picture of one eye to a recording program. Only for tools that know how to read it |
