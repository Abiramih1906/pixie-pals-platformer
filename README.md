# Pixie Pals Platformer

A 2D pixel-art platformer game built with **Godot Engine 4.3** (GDScript), created as a first-year university programming project.

---

## Features

- **Player Controller (`player.gd` / `player.tscn`):** `CharacterBody2D` physics movement with gravity, jumping, sprite directional flipping, `Camera2D` follow, and `AnimationPlayer` states (`idle`, `run`, `jump`, `fall`).
- **2D Tilemap World (`world.tscn`):** Built using Godot 4.3 `TileMapLayer` with platform layouts, props, and a continuous scrolling `ParallaxBackground` (`parallax_background.gd`).
- **Collectibles (`cherry`, `gem`, `gold`):** `Area2D` pickups that animate upward with a smooth `Tween` on player contact before freeing from the scene.
- **Enemy Behavior (`frog.gd` / `frog.tscn`):** Idle and death `AnimatedSprite2D` state machine triggered on player collision (`body_entered` / `body_exited` signals).
- **Menu & HUD (`main.tscn`, `canvas_layer.gd`):** Start/Quit navigation screen and HUD gold counter script.

---

## Controls

| Action | Key |
| :--- | :--- |
| Move Left | `Left Arrow` (`ui_left`) |
| Move Right | `Right Arrow` (`ui_right`) |
| Jump | `Up Arrow` (`ui_up`) |

---

## Project Structure

```text
pixie-pals-platformer/
├── project.godot               # Godot 4.3 configuration (main scene: world.tscn)
├── main.tscn / main.gd         # Start / Quit title menu
├── world.tscn                  # Main TileMapLayer platformer level
├── player.tscn / player.gd     # CharacterBody2D player & animations
├── frog.tscn / frog.gd         # Enemy scene & collision death logic
├── cherry.tscn / cherry.gd     # Collectible cherry pickup
├── gem.tscn / gem.gd           # Collectible gem pickup
├── gold.tscn / gold.gd         # Collectible gold pickup
├── parallax_background.*       # Scrolling background layer
├── canvas_layer.gd             # HUD gold display controller
├── player/                     # Player sprite frames (idle, run, jump, climb)
├── cherry/                     # Cherry sprite frames
├── gem/                        # Gem sprite frames
├── item-feedback/              # Pickup feedback sprites
└── environment/                # Tilesets, backgrounds, props & enemy sprites
```

---

## How to Run

1. Install **Godot Engine 4.3** (or newer Godot 4.x): https://godotengine.org/download
2. Clone this repository:
   ```bash
   git clone https://github.com/Abiramih1906/pixie-pals-platformer.git
   ```
3. Open **Godot Project Manager** → **Import** → select `pixie-pals-platformer/project.godot`.
4. Press **`F5`** (or click **Play**) to run the game.

---

## Copyright & License

Copyright (c) 2026 Abirami Hariharan (`Abiramih1906`). **All rights reserved.**  
Publicly visible for portfolio and demonstration purposes only — see [LICENSE](./LICENSE).
