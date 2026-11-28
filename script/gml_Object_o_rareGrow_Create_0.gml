event_inherited();
var _tier = scr_globaltile_dungeon_get("dungeon_tier", global.playerGridX, global.playerGridY, -4);

if (_tier == -4)
    _tier = scr_globaltile_generation_get("spawnTier", global.playerGridX, global.playerGridY, 1);

chanceToDestroy = 75 - (5 * _tier);
