function scr_unit_mp_clear_cell(arg0, arg1)
{
    for (var i = 0; i < array_length(placelist); i += 2)
        scr_collision_clear(o_controller.newgrid, (arg0 / 26) + placelist[i], (arg1 / 26) + placelist[i + 1]);
}
