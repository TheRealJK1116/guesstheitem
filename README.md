Made for Minecraft 26.4

This data pack allows you to play a minigame where you have to guess a random item by revealing its texture one pixel at a time. The fewer pixels you reveal, and the fewer incorrect guesses you make, the higher your score.

Players start with 32 points, visible on the Score Bar. Each revealed pixel reduces the score by 1. Each incorrect guess reduces the score by 4. If you hit 0 points, you lose.

When the game is active, you reveal pixels by simply breaking the bedrock blocks in creative mode, and you make item guesses by right clicking any item into the item submission box while it is in your main hand.

## Multiplayer
Up to 2 players can play at the same time. Each player gets their own **station**: an item display, a score bar, and an item submission box. Scores, titles, sounds, and game-over/results messages are all per-station, so games do not interfere with each other.

Each station can only be used by the player who claimed it. If you right click a submission box that belongs to another station, you will be told that you are not playing at that station.

## Setup Commands
There are two stations available. Build each station by running the setup commands while standing where you want that part:

| Command | Description |
| --- | --- |
| `/function guesstheitem:summon/item_display` | Creates a new station and summons its item display at your position. The display automatically aligns itself to the block grid and faces south. Stations are created in order, so run this once per player (up to 2). |
| `/function guesstheitem:summon/score_bar` | Adds (or replaces) the score bar of the nearest station (within 64 blocks). It does not have to be aligned to the block grid or rotated in any particular way. |
| `/function guesstheitem:summon/item_submission` | Adds (or replaces) the item submission box of the nearest station (within 64 blocks). It does not need to be aligned to the block grid, but it does need to be perfectly facing north, south, east, or west to function correctly (defaults to south). You right click inside the box to submit a guess. |
| `/function guesstheitem:delete/item_display` | Deletes the nearest station, including its display, score bar, and submission box. |
| `/function guesstheitem:delete/score_bar` | Deletes the score bar of the nearest station. |
| `/function guesstheitem:delete/item_submission` | Deletes the item submission box of the nearest station. |

For a two-player setup: place the two item displays at least 16 blocks apart horizontally or vertically so their 16x16 boards do not overlap, then stand near each display when summoning that station's score bar and submission box.

## Gameplay Commands
| Command | Description |
| --- | --- |
| `/function guesstheitem:start` | Claims the nearest free station for you and starts it with a rolling animation and a bedrock spreading animation. Run it near the station you want to play at. |
| `/function guesstheitem:quick_start` | Like `start`, but the game begins instantly with no animation. |
| `/function guesstheitem:leave` | Ends your current game and frees your station so another player can use it. |
| `/function guesstheitem:end` | Ends the games on every station and frees all stations. |

Both `start` and `quick_start` can also be triggered from a command block or the console; they will act on the nearest player within 64 blocks.

When a game ends (correct guess or running out of points), the station is freed automatically so the next player can use it.

## Debug Commands
Debug commands operate on the nearest station (within 64 blocks).

| Command | Description |
| --- | --- |
| `/function guesstheitem:debug/random_item` | Ends the game on the nearest station, clears its board, and displays a random item. |
| `/function guesstheitem:debug/set_item` | Ends the game on the nearest station, clears its board, and displays the item the player is holding in their mainhand. |
| `/function guesstheitem:debug/set_item_start` | Like `debug/set_item` except it starts the game. |

## Attribution
This is a fork of [Guess the Item](https://github.com/blockerlocker/guesstheitem) by BlockerLocker. The upstream project declares no license, and this fork grants none; see [NOTICE.md](NOTICE.md).
