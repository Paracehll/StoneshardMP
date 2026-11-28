scr_controller_poly_cell_update();

if (global.__light_actualize)
{
    global.__light_actualize = false;
    scr_light_actualize(true, true);
}
