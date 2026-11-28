function scr_light_grid_controller_init()
{
    global.__light_grid = __dsDebuggerGridCreate(room_width div 26, room_height div 26);
    ds_grid_clear(global.__light_grid, 0);
    global.__light_grid_fire = __dsDebuggerGridCreate(room_width div 26, room_height div 26);
    ds_grid_clear(global.__light_grid_fire, 0);
}
