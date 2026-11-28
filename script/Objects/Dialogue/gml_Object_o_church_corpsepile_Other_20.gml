script_execute_ext(scr_barrier_fill_cells_simple, placelist);

if (is_execute)
{
    if (!variable_instance_exists(id, "light_is_active"))
        scr_light_grid_set(x div 26, y div 26, 3);
}
