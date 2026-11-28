name = ds_map_find_value(global.consum_name, text_position);
ds_map_replace(data, "Name", name);
event_inherited();
