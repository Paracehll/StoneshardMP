event_inherited();
ds_map_add(data, "Bleeding_Resistance", -13);
ds_map_add(data, "Healing_Received", -26);

if (instance_number(object_index) > 1)
    instance_destroy();
