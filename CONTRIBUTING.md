# Contributing

Open an issue before a large change, so the approach can be agreed first.

## Where things are

| Path in `fsx_interiors/` | Contents |
|---|---|
| `config.lua` | What an owner can change |
| `shared/places/` | The places, one file for each group |
| `shared/make.lua` | Short forms for lists that repeat, such as nine floors |
| `shared/plan.lua` | Works out what a place needs for a choice |
| `client/main.lua` | Loads and changes places in the game |
| `server/main.lua` | Changes a place for every player |

To try a change, copy the folder to a test server and run `ensure fsx_interiors`.

## Rules

- Go to a new place in the game: the floor is there, nothing flickers, and each look, option and extra shows.
- Give a place of a newer update its `build`.
- After a change to the places, update [docs/place-list.md](docs/place-list.md) too.
- Use the names of map parts and entity sets exactly as the game has them.
- No loops while nothing changes.
- Every source file starts with its SPDX license identifier.

## Pull requests

Keep each pull request to one change. Describe what changes for the user. Contributions are accepted under the [Apache License 2.0](LICENSE).
