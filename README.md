
# Skyrim Custom Shouts

**A collection of custom shouts that lets you summon random items at your crosshair or teleport yourself to a random town in Skyrim.**

## Features

### 1. Summon Random Food
Summons a randomly selected food or drink item directly at your crosshair.

Includes:
- Sweet Rolls
- Cheese
- Bread
- Apples
- Mead
- Vegetable Soup
- Mammoth Steak
- Skooma
- And more!

### 2. Summon Random Weapon
Summons a randomly selected weapon at your crosshair.

Includes:
- Iron, Steel, Orcish, Dwarven, Elven, Glass, Ebony and Daedric weapons.
- Daggers, swords, bows, maces and war axes.
- Unique weapons such as Dawnbreaker, Chillrend, Mehrunes' Razor, Wabbajack and Wuuthrad.

### 3. Summon Mystery Item
A surprise every time you use this shout!

- **90% chance:** Summons a random item.
- **10% chance:** Teleports you to a randomly selected town.

The item pool includes food, weapons and treasures.

### Random Town Teleport

Possible destinations include:

- Whiterun
- Solitude
- Windhelm
- Markarth
- Falkreath
- Morthal
- Dawnstar
- Winterhold
- Riverwood
- Rorikstead
- Ivarstead
- Dragon Bridge
- Kynesgrove
- Shor's Stone
- Karthwasten

## Customization

Want more variety? You can add your own items and destinations!

All random selection lists are defined directly in `main.lua`.

### Adding Items

There are three item categories:

- `FOODS`
- `WEAPONS`
- `TREASURES`

To add an item, insert a new entry into the appropriate list:

```lua
{ id = 0x00000000, name = "Your Item Name" },
```

Replace the example FormID with the item's actual Skyrim FormID.

### Adding Towns

Find the `TOWNS` list in `main.lua` and add another entry:

```lua
{ id = 0x00000000, name = "Your Town Name" },
```

Use a valid map marker reference FormID supported by `Player.MoveToFormID`.

### Changing Teleport Probability

You can change the probability of random town teleportation using:

```lua
local TOWN_TELEPORT_CHANCE = 0.1
```

Examples:

| Value | Teleport Chance |
|---|---:|
| `0.05` | 5% |
| `0.1` | 10% |
| `0.25` | 25% |
| `0.5` | 50% |
| `1.0` | 100% |

The remaining probability is used for summoning a random item.

## Installation

1. Install the required mod framework and dependencies.
2. Install Skyrim Custom Shouts.
3. Launch Skyrim.
4. Load your save.
5. The custom shouts register when the save is loaded.

## Requirements

- Skyrim Special Edition / Anniversary Edition (depending on framework compatibility).
- SKSE-compatible runtime.
- Lua Loader and its required dependencies.

## Technical Details

The mod uses the following custom player functions:

- `Player.RegisterCustomShout()`
- `Player.PlaceObjectAtCrosshair()`
- `Player.MoveToFormID()`

Shouts are registered through the `SaveLoaded` event.

## Notes

- Item entries must use valid FormIDs.
- Town entries must use valid map marker references.
- Custom items from other mods require their respective plugins to be installed.
- Keep backups of `main.lua` before editing.

## Credits

Created for Skyrim and its modding community.

---

**Summon anything. Go anywhere. Let Skyrim surprise you!**
