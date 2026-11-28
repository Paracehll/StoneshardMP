event_inherited();
scr_globaltile_dungeon_set("dungeon_type", "Catacombs", gridX, gridY);
scr_globaltile_dungeon_set("dungeon_faction", object_get_name(o_vamp), gridX, gridY);
scr_globaltile_dungeon_set("dungeon_tier_max", 5, gridX, gridY);
scr_globaltile_dungeon_set("dungeon_tier_perm", false, gridX, gridY);
var _modification = isSpecial ? scr_glmap_getRandomDungeonModification("Catacombs", 100) : "N/A";
scr_glmap_InitDungeonMaps(gridX, gridY, _modification);
var _ownerName = scr_globaltile_get("Owner", gridX, gridY);
