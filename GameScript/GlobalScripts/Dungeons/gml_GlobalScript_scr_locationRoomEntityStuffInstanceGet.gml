function scr_locationRoomEntityStuffInstanceGet(arg0 = "N/A", arg1 = "N/A", arg2 = "N/A")
{
    var _entityTypeCheck = arg0 != "N/A";
    var _entityTagCheck = arg1 != "N/A";
    var _entityPresetTagCheck = arg2 != "N/A";
    var _array = [];
    
    with (o_stuff)
    {
        if (!persistent && (!instance_is(id, 9436) && !instance_is(id, 1915) && !instance_is(id, 7044) && !instance_is(id, 7036)))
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
