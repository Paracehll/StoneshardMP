function scr_light_grid_refresh()
{
    __dsDebuggerMapClear(global.__light_grid_map);
    
    if (global.__light_grid != -4)
    {
        __dsDebuggerGridDestroy(global.__light_grid);
        global.__light_grid = -4;
    }
    
    if (global.__light_grid_fire != -4)
    {
        __dsDebuggerGridDestroy(global.__light_grid_fire);
        global.__light_grid_fire = -4;
    }
    
    global.__light_grid_array = [];
    global.__light_grid_player_nearest_index = 0;
}
