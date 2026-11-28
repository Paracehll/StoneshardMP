ds_map_replace(data, "Name", name);
event_inherited();
var _list = scr_atr(recipes_list_key);

if (ds_list_find_index(_list, idName) >= 0)
{
    charge = 0;
    ds_map_replace(data, "charge", charge);
    generate_mid_text();
}
