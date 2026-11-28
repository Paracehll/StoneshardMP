event_inherited();
HP = 300;
max_hp = HP;
chanceBeOpened = 0;
is_lock = true;
var _tier = scr_globaltile_dungeon_get("dungeon_tier");

if (_tier == -4)
{
    var _mapZone = scr_globaltile_get("MapZone");
    var _tierRange = scr_globalmapGetMobTierRangeByMapZone(_mapZone);
    _tier = _tierRange.Min;
}

LVL = _tier * 2;
