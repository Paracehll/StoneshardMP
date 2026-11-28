event_inherited();
var list = ds_map_find_value(data, "lootList");

if (ds_list_size(list) > 0)
    image_index = 1;
else
    image_index = 0;
