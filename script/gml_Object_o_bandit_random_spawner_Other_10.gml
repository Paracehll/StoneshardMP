event_inherited();

if (scr_chance_value(80))
{
    var _entityID = scr_enemy_create(x, y, scr_ambush_bandit_pool(), false);
    
    with (_entityID)
        image_xscale = other.image_xscale;
    
    array_push(entitiesIDsArray, _entityID);
}
