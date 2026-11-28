event_inherited();
scr_locationRoomEntityInit(id);
var _tier = scr_globaltile_dungeon_get("dungeon_tier");

if (_tier == -4)
{
    var _mapZone = scr_globaltile_get("MapZone");
    var _tierRange = scr_globalmapGetMobTierRangeByMapZone(_mapZone);
    _tier = _tierRange.Min;
}

LVL = _tier;
is_single_use = false;
is_end = false;
name = ds_list_find_value(global.inv_text, 30);
isQuest = false;
isDoubleDoor = false;
verticalDoor = true;
bugsSpawned = true;
is_crime_door = false;
is_quest = false;
fogBehaviourEnabled = true;
collisionOffsetX = 0;
collisionOffsetY = 0;
fogOffsetX = 0;
fogOffsetY = 0;
fogOffsetSet = false;
gridX = x div 26;
gridY = y div 26;
is_vision_blocking = true;
culling = 2;
chanceBeOpened = 0;
alarm[3] = 1;
alarm[4] = 2;

checkCloseBlocker = function(arg0, arg1 = 0, arg2 = 0)
{
    if (instance_exists(arg0))
    {
        if (object_is_ancestor(arg0.object_index, o_unit) || arg0.object_index == o_runic_boulder || arg0.object_index == o_campfire_crafted)
            return false;
    }
    
    with (scr_tile_mark_get_instance(x div 26, y div 26))
    {
        if (!object_is_ancestor(object_index, c_skill_aura_smoke))
            return false;
    }
    
    if (arg1 != 0 || arg2 != 0)
    {
        with (scr_tile_mark_get_instance((x + arg1) div 26, (y + arg2) div 26))
        {
            if (!object_is_ancestor(object_index, c_skill_aura_smoke))
                return false;
        }
    }
    
    return true;
};

scr_cursorInteractionSpriteDoor();
