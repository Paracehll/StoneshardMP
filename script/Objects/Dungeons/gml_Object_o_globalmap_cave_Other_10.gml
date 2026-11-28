event_inherited();
scr_globaltile_dungeon_set("dungeon_type", "Cave", gridX, gridY);
scr_globaltile_dungeon_set("dungeon_faction", object_get_name(o_Bandit), gridX, gridY);
scr_globaltile_dungeon_set("dungeon_tier_max", 5, gridX, gridY);
scr_globaltile_dungeon_set("dungeon_tier_perm", false, gridX, gridY);
scr_glmap_InitDungeonMaps(gridX, gridY);
var _ownerName = scr_globaltile_get("Owner", gridX, gridY);
