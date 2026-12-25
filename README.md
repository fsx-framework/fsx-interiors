# fsx_interiors

<p>
  <a href="CHANGELOG.md"><img src="https://img.shields.io/badge/Version-0.1.0-CB0219?style=flat-square&labelColor=000000" alt="Version: 0.1.0"></a>
  <a href="https://docs.fivem.net/docs/"><img src="https://img.shields.io/badge/FiveM-cerulean-F40552?style=flat-square&labelColor=000000&logo=fivem&logoColor=white" alt="FiveM: cerulean"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-Apache_2.0-555555?style=flat-square&labelColor=000000" alt="License: Apache 2.0"></a>
  <a href="https://discord.gg/6qzN7UUNaG"><img src="https://img.shields.io/badge/Discord-join-5865F2?style=flat-square&labelColor=000000&logo=discord&logoColor=white" alt="Discord: join"></a>
</p>

FiveM leaves many buildings of the game empty: rooms without a floor, offices without walls, missing ships and signs. This package loads them, from the jewel store to the rooms of the updates of GTA Online, and lets your scripts change how they look.

![The living room of a mansion](docs/images/mansion.jpg)

| ![The penthouse of the casino](docs/images/casino-penthouse.jpg) | ![The jewel store](docs/images/jewel-store.jpg) | ![A house in the hills](docs/images/house.jpg) |
|---|---|---|
| Penthouse of the Diamond Casino | Vangelico jewel store | A house in the hills |

## Features

| | |
|---|---|
| **Buildings** | The jewel store, the bank vault, the morgue, the FIB, the car dealership, Bahama Mamas, the farm in Grapeseed and many more |
| **Homes** | The homes of the story, the flats, houses and penthouses of GTA Online, and the mansions |
| **Businesses** | Offices, garages, clubhouses, labs, bunker, hangar, nightclub, casino, arcade and workshops |
| **Map** | Rivers, railway tracks, yachts, aircraft carriers, billboards and the corrections of each update |
| **Looks** | Other versions of a place: a burnt farm, a wrecked dealership, a sunk ship |
| **Furniture** | Floors, walls, colours, equipment and stock, each with values to choose from |
| **Game builds** | Works with every game build. Places of newer updates are left out on older ones |
| **Your own maps** | Turn any place off, and load map parts of your own by name |
| **Scripts** | Change a place for every player or for one, from the server or in the game |

## Requirements

FXServer with the `cerulean` manifest. The package runs on its own, with or without [FSX Core](https://github.com/fsx-framework/fsx-core).

## Quick start

1. Copy the `fsx_interiors` folder into `resources`. Keep its name.
2. Add it to `server.cfg`:

   ```cfg
   ensure fsx_interiors
   ```

3. If you have a map of your own for one of the buildings, set that place to `false` in `config.lua`.

## Documentation

| Guide | What is in it |
|---|---|
| [Installation](docs/installation.md) | Install, maps of your own, update, remove |
| [Places](docs/places.md) | Change a place, add one of your own |
| [Place list](docs/place-list.md) | Every place with its looks, options and coordinates |
| [Scripting](docs/scripting.md) | Functions and events for your own scripts |
| [Troubleshooting](docs/troubleshooting.md) | Problems and what to do |

## Contributing and security

See [CONTRIBUTING.md](CONTRIBUTING.md). Report vulnerabilities privately, as described in [SECURITY.md](SECURITY.md). For questions, join the [Discord](https://discord.gg/6qzN7UUNaG).

## License

[Apache License 2.0](LICENSE).

FSX is an independent project. It is not affiliated with Rockstar Games, Take-Two Interactive or Cfx.re.
