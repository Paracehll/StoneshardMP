image_index = (is_throw && image_number == 2) ? 1 : 0;
i_index = image_index;

if (ds_map_find_value(data, "is_fire") == true)
    scr_torch_on(true);

event_inherited();
