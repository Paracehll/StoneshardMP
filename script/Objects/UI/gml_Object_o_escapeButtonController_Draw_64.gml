var _instances = "";

for (var _i = 0; _i < ds_list_size(instancesList); _i++)
    _instances += (object_get_name(ds_list_find_value(instancesList, _i).object_index) + "\n");

var _events = "";

for (var _i = 0; _i < ds_list_size(eventsList); _i++)
    _events += (string(ds_list_find_value(eventsList, _i)) + "\n");

scr_drawText(50, 500, _instances, 16777215, 0, 0, global.f_dmg, 1);
scr_drawText(400, 500, _events, 16777215, 0, 0, global.f_dmg, 1);
