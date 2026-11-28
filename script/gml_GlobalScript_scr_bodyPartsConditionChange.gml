function scr_bodyPartsConditionChange(arg0 = id, arg1 = 0)
{
    with (arg0)
    {
        var key = ds_map_find_first(Body_Parts_map);
        
        repeat (ds_map_size(Body_Parts_map))
        {
            scr_injuryChange(id, key, arg1);
            key = ds_map_find_next(Body_Parts_map, key);
        }
    }
}
