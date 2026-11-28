var _tilePlacesArray = scr_free_tile_array(x, y, 1, false, true, true);

if (_tilePlacesArray == -4)
    _tilePlacesArray = [0, 0];
else
    array_insert(_tilePlacesArray, 0, 0, 0);

var _size = ds_list_size(slotList);

for (var i = 0; i < _size; i++)
{
    var _slot = ds_list_find_value(slotList, i);
    var _mob = ds_list_find_value(_slot, irandom(ds_list_size(_slot) - 1));
    _mob = scr_FindMobByTag(_mob, faction, tier, disabledMobType, "Any", false);
    
    if (array_length(_tilePlacesArray) >= 2)
    {
        var _xTarget = x + _tilePlacesArray[0];
        var _yTarget = y + _tilePlacesArray[1];
        var _entityID = scr_enemy_create(_xTarget, _yTarget, _mob, false);
        array_push(entitiesIDsArray, _entityID);
        array_delete(_tilePlacesArray, 0, 2);
    }
}
