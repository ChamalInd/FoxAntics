# Foxy Antics

A 2D platformer made with Godot. Run, jump and climb through three levels, stomp enemies, collect coins and reach the flag.

## Screenshots

| Main menu | Gameplay | Level completed |
|:---:|:---:|:---:|
| ![Main menu](screenshots/main_menu.png) | ![Gameplay](screenshots/gameplay.png) | ![Game over](screenshots/game_over.png) |

## Features

- Three levels that scroll horizontally and vertically
- Snails, chickens, pigs, shooting plants and moving blade heads
- Stomp attacks, spikes, trampolines, moving platforms and lifts
- Coins and fruit pickups
- Parallax forest backgrounds
- Lives, score and saved high scores
- Sound effects and music

## Controls

| Input | Action |
|---|---|
| A / D | Move left and right |
| Space | Jump, start the game and continue after a level |
| R | Restart the level |
| Q | Return to the main menu |

## Getting started

You need [Godot 4.8](https://godotengine.org/download).

```bash
git clone https://github.com/ChamalInd/FoxAntics.git
```

1. Open Godot and click **Import**.
2. Select `project.godot` in the `FoxAntics` folder.
3. Press **F5** to run the game.

## How to play

Make your way to the flag in each level. Jump on enemies to defeat them, and avoid touching them from the side, spikes and long falls into pits. You lose a life when you're hurt or fall off, and the run ends when you have none left.

## Project structure

```
FoxAntics/
├── assets/      # Art, audio and fonts
├── classes/     # Shared classes
├── globals/     # Autoloads: game, score and signal management
├── resources/   # Tile set and other resources
└── scenes/      # Game scenes and their scripts
```

## Credits

- [Background art](https://free-game-assets.itch.io/)
- [Spinning coin](https://opengameart.org/content/spinning-coin)
- [Pixel explosion](https://opengameart.org/content/pixel-explosion-12-frames)
- [Pixel Adventure](https://pixelfrog-assets.itch.io/pixel-adventure-1) by Pixel Frog
- [Sunny Land](https://ansimuz.itch.io/sunny-land-pixel-game-art) by ansimuz
- [Pixel Platformer](https://kenney.nl/assets/pixel-platformer) by Kenney
- [Kenney music loops](https://gamesounds.xyz/?dir=Kenney%27s%20Sound%20Pack/Music%20Loops/Loops)
