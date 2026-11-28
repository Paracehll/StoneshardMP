function scr_locationRoomEntityInsectsInstanceGet(arg0 = "N/A", arg1 = "N/A", arg2 = "N/A")
{
    var _entityTypeCheck = arg0 != "N/A";
    var _entityTagCheck = arg1 != "N/A";
    var _entityPresetTagCheck = arg2 != "N/A";
    var _array = [];
    
    with (c_simpleAnimal)
    {
        if (!persistent)
        {
            if (!_entityTypeCheck || roomEntityType == arg0)
            {
                if (!_entityTagCheck || roomEntityTag == arg1)
                {
                    if (!_entityPresetTagCheck || roomEntityPresetTag == arg2)
                        array_push(_array, id);
                }
            }
        }
    }
    
    return _array;
}
