scr_globalmapPaperUpdateRegion(ds_map_find_value(data, "idName"));
event_inherited();
scr_characterStatsUpdateAdd("usedMaps", 1);
var _list = scr_atr("Books_Read");
var _index = ds_list_find_index(_list, idName);

if (_index < 0)
    ds_list_add(_list, idName);

with (object_index)
{
    charge = 0;
    ds_map_replace(data, "charge", charge);
    generate_mid_text();
}
