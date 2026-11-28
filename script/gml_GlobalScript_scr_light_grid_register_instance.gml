function scr_light_grid_register_instance(arg0)
{
    var _key = arg0;
    
    if (!ds_map_exists(global.__light_grid_map, _key))
    {
        ds_map_set(global.__light_grid_map, _key, true);
        array_push(global.__light_grid_array, arg0);
        global.__light_grid_player_nearest[global.__light_grid_player_nearest_index] = arg0;
        global.__light_grid_player_nearest_index++;
    }
}
