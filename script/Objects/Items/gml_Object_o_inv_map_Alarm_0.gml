event_inherited();
var _list = scr_atr("Books_Read");
var _index = ds_list_find_index(_list, idName);

if (_index >= 0)
{
    ds_map_set(data, "charge", 0);
    charge = 0;
}

generate_mid_text();
