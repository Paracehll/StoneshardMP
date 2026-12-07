# Decompiled GML script layout

All 28,063 decompiled scripts from the game live under this folder. They are
grouped first by script kind, then by what the script does. Filenames are
unchanged, so a script can still be found with a filename search.

```
GlobalScripts/   gml_GlobalScript_*, plus loose scripts such as scr_* and detailed_items_*
Objects/         gml_Object_* (one file per object event)
Rooms/           gml_RoomCC_* and gml_Room_* (room creation / instance code)
```

The category folders are named after game systems: AI / Combat / Items /
Skills / StatusEffects / Quests / Dialogue / Dungeons / WorldMap / UI /
Rendering / Audio / Pathfinding / Saving / Input / Localization / Data /
Attributes / NPCs / Enemies / Player / Mod / Dev / Effects / WorldObjects /
Utilities / Tests / Menus / Brynn / Osbrook_Oaken / Mannshire / Wilderness /
OtherTowns / Story.

Classification is filename-based and heuristic: a script is placed by the
first matching keyword in its name (camelCase is split into words first). The
rules are ordered from specific to general, e.g. Mod and Dev before game
systems, Items before UI, Dungeons before Rendering. A few names are ambiguous
(`o_a_*` effects, generic room props); those are grouped with the closest
system, with unmatched object events left in `Objects/WorldObjects`.

Because these are decompiled reference files, moving them does not change any
script name or game/mod behavior.
