event_inherited();

with (loot_object)
{
    if (!is_throw && ds_map_find_value(data, "is_fire") == true)
    {
        var _is_ground = scr_is_ground(x, y);
        
        if (_is_ground != 1)
        {
            scr_torch_off(_is_ground != 1);
            
            if (object_is(object_index, 1195))
                scr_lamp_attach_to_belt(false);
        }
        
        scr_torch_loot_light_active_update(false);
    }
}
