event_inherited();
var _tier = scr_globaldungeonTierGet();
var _faction = scr_globaltile_dungeon_get("dungeon_faction");
_faction = scr_faction_get_faction(_faction);

repeat (100)
{
    var _enemy = scr_FindMobByTag(choose("Fighter", "Tank"), _faction, _tier, "spectre", "Any", false);
    
    if (_enemy && string_count("skeleton", object_get_name(_enemy)) > 0)
    {
        var _entityID = -4;
        
        with (scr_enemy_create(x, y, _enemy))
        {
            is_quest_corpse = true;
            instance_destroy_enemy_not_execute(true);
            _entityID = corpse;
        }
        
        array_push(entitiesIDsArray, _entityID);
        break;
    }
}
