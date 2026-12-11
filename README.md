# PoE2 1.0 Passive Tree Planner

A single-file, offline Path of Exile 2 passive tree planner for the **1.0 Full Release** tree.
No build step, no server, no dependencies: open `index.html` in a browser and it works.

![preview](docs/preview.png)

## Features

- **All 12 classes.** Choosing a class sets its real start node from the official data (Shadow and Monk share one start, as do Duelist/Mercenary, Ranger/Huntress, Marauder/Warrior, Witch/Sorceress, Templar/Druid).
- **Click to allocate.** Every click pathfinds from your allocated nodes, so the route is always legal — no illegal clusters.
- **Right-click / shift-click to deallocate**, with pruning of any node that loses its connection to the start.
- **Ascendancy trees.** Pick an ascendancy and the view jumps to it, pre-allocates the entry node, and counts ascendancy points separately.
- **Hover tooltips** with the official stat text for every node.
- **Search to jump**, plus *Fit* (zoom to your path) and *Whole tree* views.
- **Shareable links.** *Copy link* encodes the build into the URL hash; opening the link restores the exact allocation.

## Data

The tree data is GGG's own export, embedded into `index.html` at build time:

- Source: <https://github.com/grindinggear/poe2-skilltree-export> (`data.json`, ~5.3 MB)
- Tree contents: 5,593 nodes, 6,612 connections, 38 keystones, 68 jewel sockets.

To rebuild the page against a newer export:

```bash
curl -sL https://raw.githubusercontent.com/grindinggear/poe2-skilltree-export/HEAD/data.json -o data.json
bash tools/fetch-data.sh data.json
```

`tools/fetch-data.sh` trims the export to the fields the planner needs and prints the size of the payload to re-embed.

## Limitations

- Rendering and allocation only — no gems, gear, or damage modelling. It is not a Path of Building replacement.
- Ascendancy point limits are counted, not enforced.
- Data is whatever export you embedded; the page does not auto-update.

## Attribution and disclaimer

Path of Exile 2 and its passive tree data are © Grinding Gear Games. The tree data is used from GGG's public
[skilltree export](https://github.com/grindinggear/poe2-skilltree-export). This project is an unofficial
fan tool, not affiliated with or endorsed by Grinding Gear Games.

The planner code in this repository is MIT licensed (see `LICENSE`).
