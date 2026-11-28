event_inherited();
var _entityID = scr_enemy_create(x, y, choose(3377, 5492, 3684), true);

with (_entityID)
    image_xscale = other.image_xscale;

array_push(entitiesIDsArray, _entityID);
