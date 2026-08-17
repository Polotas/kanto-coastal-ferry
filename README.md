# Kanto Coastal Ferry

A Pokémon Gen 1 Recomp mod that adds a coastal ferry service between Pallet Town, Cinnabar Island, and the beach area near Fuchsia City.

The mod introduces permanent sailor and boat objects, interactive dialogue, and fade-based map transitions for a simple and atmospheric way to travel along Kanto's southern coastline.

## Features

- Adds a ferry service connecting Pallet Town and Cinnabar Island.
- Adds a planned coastal connection between Cinnabar Island and the beach near Fuchsia City.
- Adds sailor NPCs and boat objects to the affected maps.
- Uses interactive dialogue before each journey.
- Uses fade transitions during map warps.
- Keeps the implementation lightweight and focused on existing Gen 1 map resources.

## Current Routes

| Departure | Destination | Status |
|---|---|---|
| Pallet Town | Cinnabar Island | Available |
| Cinnabar Island | Pallet Town | Available |
| Cinnabar Island | Fuchsia coastal area | In development / coordinate-dependent |
| Fuchsia coastal area | Cinnabar Island | In development / coordinate-dependent |

The Fuchsia connection is intended to use the beach or coastal route near Fuchsia City rather than placing the ferry directly inside Fuchsia City.

## Demonstration

<!-- Replace the placeholder below with your uploaded GitHub video URL. -->

[Watch the Kanto Coastal Ferry demonstration](VIDEO_URL_HERE)

### Adding a video to this README on GitHub

GitHub does not provide a normal `video` upload button directly inside the README editor. The easiest method is to upload the video in a GitHub issue, pull request, discussion, or comment in your repository. After the upload finishes, GitHub generates an asset URL. Copy that URL and use it in the README.

The most compatible Markdown format is:

```markdown
[Watch the Kanto Coastal Ferry demonstration](https://github.com/USER/REPOSITORY/assets/VIDEO-ASSET-ID)
```

You can also try an embedded player using the following HTML format:

```html
<video controls src="https://github.com/USER/REPOSITORY/assets/VIDEO-ASSET-ID" width="720"></video>
```

If the embedded player does not render in the repository overview, keep the Markdown link instead. The link format is generally the most reliable option for visitors on different devices.

## Installation

1. Download or clone this repository.
2. Copy the mod folder into the Pokémon Gen 1 Recomp mods directory.
3. Confirm that `main.lua` is located at the root of the mod folder.
4. Confirm that the boat asset is located at `gfx/sprites/boat.png`.
5. Launch the game and verify that the mod is enabled.
6. Visit the Pallet Town port and speak with the sailor.

A valid mod layout should look like this:

```text
Kanto_Coastal_Ferry/
├── main.lua
├── manifest.json
├── README.md
└── gfx/
    └── sprites/
        └── boat.png
```

## Asset Requirements

The boat sprite must use the exact filename `boat.png`. The path is case-sensitive on some systems, so `Boat.png`, `boat.PNG`, and `boat.png.png` should not be treated as equivalent.

The current prototype registers the sprite as a single 16×16 frame. The image should therefore be exported in the dimensions expected by the recomp sprite pipeline, with a transparent background and no additional canvas around the boat.

## Development Notes

The current implementation uses existing map object definitions and map scripts. Sailors handle the travel dialogue, while the boat objects provide a permanent visual landmark at each port.

The exact coordinates for the Fuchsia-side port must be confirmed against the coastal map used by the project. The intended location is the beach or southern coastal route near Fuchsia City, not the interior of `FUCHSIA_CITY` itself.

Before releasing a new version, verify the following points:

- The sailor appears on every port map.
- The boat appears without an opaque background.
- The player arrives on a walkable tile.
- The return journey does not place the player inside water, scenery, or another object.
- Object indices do not conflict with existing map objects.
- Declining the dialogue leaves the player in the original position.

## Project Status

This project is an experimental quality-of-life and world-expansion mod for Pokémon Gen 1 Recomp. The Pallet Town ↔ Cinnabar Island route is the initial working prototype. The coastal Fuchsia connection is being refined as the correct map identifier and dock coordinates are confirmed.

## Version

Current development version: `0.11.0`

## License

This project is an unofficial fan-made modification. Pokémon and all related characters, names, and assets are property of their respective rights holders.
