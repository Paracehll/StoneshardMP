event_inherited();

if (scr_chance_value(35))
{
    var _entityID = scr_enemy_create(x, y, 3959, false);
    
    with (_entityID)
        scr_effect_create(1426, -1, id, id);
    
    array_push(entitiesIDsArray, _entityID);
}
