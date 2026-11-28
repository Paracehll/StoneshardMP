function scr_locationRoomStaticInstancesUpdatePresetTag(arg0, arg1, arg2, arg3)
{
    var _instancesListSize = ds_list_size(arg0);
    
    for (var _i = 0; _i < _instancesListSize; _i++)
    {
        with (ds_list_find_value(arg0, _i))
        {
            if (scr_locationRoomEntityIs(id))
            {
                scr_locationRoomEntityGenerateType(id, arg1);
                scr_locationRoomEntityGenerateTag(id, arg2);
                scr_locationRoomEntityGeneratePresetTag(id, arg3);
            }
            else if (instance_is(id, 77))
            {
                type = arg1;
                tag = arg2;
                presetTag = arg3;
            }
            else
            {
            }
        }
    }
}
