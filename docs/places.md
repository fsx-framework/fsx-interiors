# Places

- [Change a place](#change-a-place)
- [Looks, options, extras and colours](#looks-options-extras-and-colours)
- [Places that need a newer game](#places-that-need-a-newer-game)
- [Add a place](#add-a-place)

A place is a building, a room or a piece of the map. Most are loaded without any setup. The [place list](place-list.md) has all of them.

## Change a place

In `config.lua`, under `Config.places`:

| Value | What it does |
|---|---|
| `farm = 'burnt'` | Shows another look |
| `hangar = { options = { office = 'modern' }, color = 4 }` | Changes parts of a place. What you leave out is as usual |
| `red_carpet = true` | Loads a place that is off |
| `hospital = false` | Leaves the place alone, for a [map of your own](installation.md#maps-of-your-own) |

```lua
Config.places = {
    farm = 'burnt',
    red_carpet = true,
    hospital = false,
    arcadius_office = { look = 'vintage', options = { cash = 12 }, extras = { 'drinks' } },
    hangar = {
        options = { office = 'modern', bedroom = false },
        extras = { crane = false },
        color = 4,
    },
}
```

Run `ensure fsx_interiors` afterwards. A place that you set to `false` stays loaded for players who are online, until they join again.

Scripts can change a place while the server runs, for everyone or for one player. See [Scripting](scripting.md).

## Looks, options, extras and colours

| | | Example |
|---|---|---|
| `look` | One version of the whole place | `look = 'burnt'` |
| `options` | One value for each part of the place, such as the floor or the furniture. `false` shows none | `options = { floor = 3, office = 'modern' }` |
| `extras` | Single things, each there or not | `extras = { 'drinks', chairs = false }` |
| `color` | A number, for walls and furniture that the game can colour | `color = 4` |

Values with numbers for a stock, such as `cash` or `drinks`, grow: `3` shows more than `1`.

## Places that need a newer game

Some places came with updates of the game. The place list names the game build that they need. Choose the build of your server in `server.cfg`:

```cfg
set sv_enforceGameBuild 3258
```

On a server with an older build these places are left out. FiveM lists the builds in its [documentation](https://docs.fivem.net/docs/server-manual/server-commands/#sv_enforcegamebuild-build).

## Add a place

`Config.own` loads other map parts, by name:

```lua
Config.own = {
    my_club = {
        label = 'My club', x = 120.0, y = -1290.0, z = 29.0,
        look = 'open',
        looks = {
            open = { parts = { 'my_club_open' }, sets = { 'lights_on' } },
            closed = { parts = { 'my_club_closed' } },
        },
        options = {
            floor = { default = 'wood', values = { wood = { sets = { 'floor_wood' } }, stone = { sets = { 'floor_stone' } } } },
        },
        extras = {
            stage = { sets = { 'stage' }, on = true },
        },
        tints = { 'floor_stone' }, colors = 5, color = 0,
    },
}
```

| Field | |
|---|---|
| `label` | Its name |
| `x`, `y`, `z` | A point inside the room. Needed for `sets` |
| `rooms` | Points such as `{ { 1.0, 2.0, 3.0 } }`, when the furniture is in more than one room, or when `x`, `y`, `z` is also in the bounds of the room next to it |
| `build` | The game build that the map parts need |
| `parts` | Map parts (IPLs) to load |
| `without` | Map parts that must not be loaded at the same time |
| `sets` | Furniture (entity sets) that is always there |
| `looks`, `look` | Looks with `parts` and `sets` of their own, and the usual one |
| `options` | For each option its `values`, with `parts` and `sets`, and the `default`. Without `default` nothing is shown until somebody chooses |
| `extras` | Things to turn on or off, with `parts` and `sets`. `without` names what an extra takes away. `on = true`: there unless somebody takes it away |
| `tints`, `colors`, `color` | Furniture that takes a colour, the highest number, and the usual one |
| `off` | `true`: loaded only when `Config.places` or a script asks for it |
