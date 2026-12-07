event_inherited();

if (instance_exists(target))
{
    if (ds_map_find_value(target.Body_Parts_map, Body_Part) >= 90)
        instance_destroy();
}
