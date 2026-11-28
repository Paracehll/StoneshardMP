event_inherited();
var _tier = scr_globaltile_dungeon_get("dungeon_tier");

if (_tier == -4)
{
    var _mapZone = scr_globaltile_get("MapZone");
    var _tierRange = scr_globalmapGetMobTierRangeByMapZone(_mapZone);
    _tier = _tierRange.Min;
}

HP = 200;
max_hp = HP;
is_lock = true;
LVL = _tier * 1.5;
