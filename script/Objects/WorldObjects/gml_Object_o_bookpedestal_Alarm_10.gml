if (scr_is_in_dungeon())
{
    var _entityID = -4;
    var _objectIndex = scr_contract_exists("catacombs_Posters") ? 1901 : 4352;
    var _instancesList = __dsDebuggerListCreate();
    var _instancesListSize = instance_place_list(x, y, _objectIndex, _instancesList, false);
    
    for (var _i = 0; _i < _instancesListSize; _i++)
    {
        with (ds_list_find_value(_instancesList, _i))
        {
            if (roomEntityTag != "drop")
                _entityID = id;
        }
        
        if (_entityID != -4)
        {
            bookID = _entityID;
            
            with (bookID)
            {
                placelist = [0, 0, 0, 1];
                depthshift = 25;
            }
            
            break;
        }
    }
    
    _instancesList = __dsDebuggerListDestroy(_instancesList);
}
