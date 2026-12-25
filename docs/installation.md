# Installation

- [Install](#install)
- [Check that it works](#check-that-it-works)
- [Maps of your own](#maps-of-your-own)
- [Update](#update)
- [Remove](#remove)

## Install

1. Copy the `fsx_interiors` folder into your server's `resources`. Keep the folder name.

2. Add it to `server.cfg`, before the maps and scripts that use the buildings:

   ```cfg
   ensure fsx_interiors
   ```

3. Restart the server.

The package needs no other resource and no permissions. Use only one resource that loads the buildings of the game.

## Check that it works

Go to the jewel store at `-630.4, -236.7, 38.1`. The room has a floor, walls and showcases.

## Maps of your own

A map that replaces a building can overlap with it. Turn that building off in `config.lua`:

```lua
Config.places = {
    hospital = false,
}
```

The [place list](place-list.md) has all names.

## Update

1. Keep your `config.lua`.
2. Replace the `fsx_interiors` folder, and put your `config.lua` back.
3. Read the [changelog](../CHANGELOG.md) for new or changed places.
4. Restart the server.

## Remove

Remove the line from `server.cfg`, delete the folder and restart the server. Nothing is stored.
