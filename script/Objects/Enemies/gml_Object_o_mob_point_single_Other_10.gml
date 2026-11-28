event_inherited();

if (scr_chance_value(spawnChance))
{
    var _tier = scr_globaldungeonTierGet();
    var _faction = scr_globaltile_dungeon_get("dungeon_faction");
    var _entityID = -4;
    _faction = scr_faction_get_faction(_faction);
    array_shuffle(mobRole);
    var _length = array_length(mobRole);
    
    for (var i = 0; i < _length; i++)
    {
        _entityID = scr_enemy_create(x, y, scr_FindMobByTag(mobRole[i], _faction, _tier, "spectre", "Any", false));
        
        if (_entityID != -4)
            break;
    }
    
    array_push(entitiesIDsArray, _entityID);
}
