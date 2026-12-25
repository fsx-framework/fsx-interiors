# Scripting

- [For every player](#for-every-player)
- [For one player](#for-one-player)
- [In the player's game](#in-the-players-game)
- [Values](#values)
- [Codes](#codes)
- [Examples](#examples)

What a player sees is the first of these that says something about a place:

1. A script in this player's game.
2. A server script, for this player.
3. A server script, for everyone.
4. `config.lua`.

`nil` as the value takes a choice back, and the next one counts again.

## For every player

Server exports. The change holds until `fsx_interiors` or the server restarts, also for players who join later.

| Function | What it does | Returns |
|---|---|---|
| `setPlace(id, value)` | Changes a place for everyone | `true`, or `false` and a [code](#codes) |
| `getPlace(id)` | What everyone sees: `{ look, options, extras, color }` | the table, `false` when it is off, `nil` for an unknown place |
| `getPlaces()` | All places, in the form of [Add a place](places.md#add-a-place) | a table by id |

```lua
-- server: the farm burns down
local ok, code = exports.fsx_interiors:setPlace('farm', 'burnt')
```

## For one player

Server exports. The change holds until the player leaves, or `fsx_interiors` restarts.

| Function | What it does | Returns |
|---|---|---|
| `setPlaceFor(player, id, value)` | Changes a place for one player | `true`, or `false` and a [code](#codes) |
| `getPlace(id, player)` | What the server chose for this player, or else for everyone | as above |

```lua
-- server: this player's hangar has a modern office and a blue floor
exports.fsx_interiors:setPlaceFor(source, 'hangar', { options = { office = 'modern' }, color = 2 })
```

## In the player's game

Client exports. They change a place in this game only.

| Function | What it does | Returns |
|---|---|---|
| `setPlace(id, value)` | Changes a place | `true`, or `false` and a [code](#codes) |
| `getPlace(id)` | What this player sees | the table, `false` when it is off, `nil` for an unknown place |
| `getPlaces()` | All places | a table by id |

`fsx_interiors:changed` is a client event after each change, with the id and what is shown now:

```lua
AddEventHandler('fsx_interiors:changed', function(id, shown)
    if id == 'farm' and shown and shown.look == 'burnt' then
        -- start the smoke
    end
end)
```

## Values

| Value | |
|---|---|
| `true` | The usual look |
| `false` | Not loaded. Players inside a room fall when it goes, so move them out first |
| `'burnt'` | Another look |
| `{ look, options, extras, color }` | Any of the four. What you leave out is as usual |
| `nil` | Takes your choice back |

`extras` is a list of names, or names with `true` and `false`: `{ 'drinks', chairs = false }`. What `getPlace` returns is a value too.

The [place list](place-list.md) has all ids and names. [Places](places.md#looks-options-extras-and-colours) explains them.

## Codes

| Code | |
|---|---|
| `NOT_FOUND` | There is no such place |
| `GAME_BUILD` | The place needs a newer [game build](places.md#places-that-need-a-newer-game) |
| `BAD_LOOK` | The place has no such look |
| `BAD_OPTION` | The place has no such option, or the option no such value |
| `BAD_EXTRA` | The place has no such extra |
| `BAD_COLOR` | The place has no colours, or no such number |
| `PLAYER_NOT_FOUND` | No player has this id |
| `INVALID_ARGUMENT` | The value is none of the [values](#values) |

## Examples

A flat with furniture of its own for each owner. Players in different routing buckets can use the same room:

```lua
-- server
local function enterFlat(player, style)
    exports.fsx_interiors:setPlaceFor(player, 'eclipse_penthouse_1', { look = style })
    SetPlayerRoutingBucket(player, 1000 + player)
    SetEntityCoords(GetPlayerPed(player), -786.87, 315.76, 217.64, false, false, false, false)
end

local function leaveFlat(player)
    SetPlayerRoutingBucket(player, 0)
    exports.fsx_interiors:setPlaceFor(player, 'eclipse_penthouse_1', nil)
end
```

A weed farm that grows while the server runs:

```lua
-- server
CreateThread(function()
    for stage = 1, 3 do
        exports.fsx_interiors:setPlace('weed_farm', { options = { plants = stage } })
        Wait(20 * 60 * 1000)
    end
end)
```
