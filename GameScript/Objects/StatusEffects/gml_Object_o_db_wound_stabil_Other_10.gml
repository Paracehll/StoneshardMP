event_inherited();

if (instance_exists(target))
{
    if (ds_map_find_value(target.Body_Parts_map, Body_Part) > 50)
    {
        var _object = __asset_get_index(string_replace(object_get_name(object_index), "2", "1"));
        scr_inst_change_buffs(_object);
    }
}
