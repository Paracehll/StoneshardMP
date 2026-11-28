function scr_light_grid_init()
{
    global.__light_grid_map = __dsDebuggerMapCreate();
    global.__light_grid_array = [];
    global.__light_grid_player_nearest = array_create(128, -4);
    global.__light_grid_player_nearest_index = 0;
    global.__light_grid = -4;
    global.__light_grid_fire = -4;
    global.__light_actualize = false;
}
