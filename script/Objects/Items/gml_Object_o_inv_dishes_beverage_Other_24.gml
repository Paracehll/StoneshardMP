event_inherited();
var _drunkList = ds_map_find_value(global.characterDataMap, "Drink_And_Be_Merry!");
var _index = ds_list_find_index(_drunkList, object_get_name(object_index));

if (_index >= 0)
{
    ds_list_delete(_drunkList, _index);
    
    if (ds_list_size(_drunkList) == 0)
        scr_steam_achivment("Drink_And_Be_Merry");
}

with (o_player)
    scr_noise_produce(scr_noise_food(), grid_x, grid_y);
