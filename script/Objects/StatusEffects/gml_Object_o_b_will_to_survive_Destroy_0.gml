event_inherited();

with (owner)
{
    var key = ds_map_find_first(Body_Parts_map);
    
    repeat (ds_map_size(Body_Parts_map))
    {
        scr_injuryChange(id, key, 0, 1);
        key = ds_map_find_next(Body_Parts_map, key);
    }
}
