if (!is_generation)
{
    if (is_new)
    {
        if (is_weapon)
        {
            scr_weapon_generation();
            event_perform_object(inv_object, ev_other, ev_user7);
        }
        else
        {
            if (need_perform)
                event_perform_object(inv_object, ev_create, 0);
            
            event_perform_object(inv_object, ev_alarm, 0);
            ds_map_add(data, "Name", name);
            ds_map_add(data, "charge", charge);
            ds_map_add(data, "identified", identified);
            image_index = i_index;
        }
    }
    else if (!is_weapon)
    {
        name = ds_map_find_value(data, "Name");
        charge = ds_map_find_value(data, "charge");
        identified = ds_map_find_value(data, "identified");
    }
    else
    {
        idName = ds_map_find_value(data, "idName");
        Material = string(scr_weapon_array_get_simple("Mat"));
    }
    
    is_generation = true;
}

scr_loot_mask_update();
scr_set_hl();
var _sprite_index_lt = __asset_get_index(sprite_get_name(sprite_index) + "_lt");

if (_sprite_index_lt != -1)
    scr_set_lt(_sprite_index_lt);

alarm[1] = -1;
