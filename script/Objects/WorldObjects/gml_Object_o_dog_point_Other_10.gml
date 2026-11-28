event_inherited();
var _tier = scr_globaldungeonTierGet();
var _mob = 3945;

if (_tier > 3)
    _mob = choose(3945, 3948);

var _entityID = -4;

if (_tier == 1)
{
    if (scr_chance_value(25, 1))
        _entityID = scr_enemy_create(x, y, _mob, true);
}
else
{
    _entityID = scr_enemy_create(x, y, _mob, true);
}

with (_entityID)
    image_xscale = other.image_xscale;

array_push(entitiesIDsArray, _entityID);
