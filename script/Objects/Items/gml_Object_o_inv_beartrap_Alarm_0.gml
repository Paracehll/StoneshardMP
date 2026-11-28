event_inherited();

if (is_new)
    scr_consum_add_damage("Piercing_Damage", 30);

i_index = 3 - ds_map_find_value_ext(data, "Duration", 1);
