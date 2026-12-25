# Troubleshooting

Messages of the package start with `[fsx_interiors]`: in the server console for `config.lua`, in the player's F8 console for rooms.

| Problem | What to do |
|---|---|
| Walls or objects flicker, or two buildings stand in each other | A map of your own is at the same spot. Set the place to [`false`](places.md#change-a-place) and join again |
| A building is still empty | Look for it in the [place list](place-list.md). It may be off, or need a [newer game build](places.md#places-that-need-a-newer-game). If it is not in the list, [add it](places.md#add-a-place) |
| Two garage floors of an office stand in each other | Load one floor at a time. The floors 2 and 3 are off for this reason |
| My change in `config.lua` does not show | Run `ensure fsx_interiors`. After `false`, players have to join again |
| "config.lua: ... is not a place" | The id is misspelled. See the [place list](place-list.md) |
| "config.lua: ... has no such look", "option", "extra" or "color" | The place is as usual instead. See the [place list](place-list.md) for its names |
| "config.lua: ... needs a newer game build" | The place is left out. See [game builds](places.md#places-that-need-a-newer-game) |
| "no room at ..." | The point of a place in `Config.own` is not inside its room, or its map part has another name |
| A player falls through the floor after a teleport | Freeze the player until `HasCollisionLoadedAroundEntity` is true. The game needs a moment to load the room |
| The doors of a building are locked | The game locks some doors. Open them with a door script |
