event_inherited();
var _entityID = scr_enemy_create(x, y, 9393, false, false);

with (_entityID)
    image_xscale = other.image_xscale;

array_push(entitiesIDsArray, _entityID);
