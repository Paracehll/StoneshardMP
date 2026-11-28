name = ds_map_find_value_ext(global.book_name, idName, "N/A");
ds_map_replace(data, "Name", name);
desc = ds_map_find_value_ext(global.book_desc, idName, "N/A");
type = ds_map_find_value_ext(global.book_type, idName, "");
var _list = scr_atr("Books_Read");
var _index = ds_list_find_index(_list, idName);

if (_index >= 0)
    ds_map_replace(data, "is_execute", true);

generate_mid_text();
text = "";
event_inherited();
max_charge = 1;
draw_charges = false;
