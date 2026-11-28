function scr_controller_poly_cell_init()
{
    global.poly_cell_exists = false;
    global.poly_cell_array = [];
    global.poly_cell_map = __dsDebuggerMapCreate();
    global.poly_cell_collision_clear_enable = true;
}

function scr_controller_poly_cell_refresh()
{
    global.poly_cell_exists = false;
    global.poly_cell_array = [];
    __dsDebuggerMapClear(global.poly_cell_map);
}
