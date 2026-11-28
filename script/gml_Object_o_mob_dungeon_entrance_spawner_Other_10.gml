event_inherited();

if (scr_chance_value(100))
{
    var _tier = scr_globaldungeonTierGet();
    var _faction = __asset_get_index(scr_globaltile_dungeon_get("dungeon_faction"));
    var _mob = scr_FindMobByTag("Any", "Brigand", _tier, "", "Any", false);
    var _entityID = scr_enemy_create(x, y, _mob, false);
    
    with (_entityID)
        image_xscale = other.image_xscale;
    
    array_push(entitiesIDsArray, _entityID);
}
