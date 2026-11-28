function scr_glmap_addLocation(arg0, arg1, arg2, arg3, arg4, arg5)
{
    scr_glmap_removeLocation(arg0, arg1);
    
    if (arg2 != "Wild")
    {
        var _data = 
        {
            x: arg0,
            y: arg1,
            type: arg2,
            subtype: arg3,
            class: arg4,
            name: arg5
        };
        ds_map_add(global.locationMap, string(arg0) + "_" + string(arg1), _data);
        ds_map_add(global.locationMapName, arg5, _data);
        
        if (ds_map_exists(global.locationMapClass, arg4))
            array_push(ds_map_find_value(global.locationMapClass, arg4), _data);
        else
            ds_map_add(global.locationMapClass, arg4, [_data]);
        
        if (ds_map_exists(global.locationMapType, arg2))
            array_push(ds_map_find_value(global.locationMapType, arg2), _data);
        else
            ds_map_add(global.locationMapType, arg2, [_data]);
        
        if (ds_map_exists(global.locationMapSubtype, arg3))
            array_push(ds_map_find_value(global.locationMapSubtype, arg3), _data);
        else
            ds_map_add(global.locationMapSubtype, arg3, [_data]);
    }
}
