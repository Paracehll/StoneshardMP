if (!scr_pat_prototype(x, y, 1, 0) && !scr_pat_prototype(x, y, -1, 0))
{
    instance_destroy();
    scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
    exit;
}

if (!scr_pat_prototype(x, y, 0, 1) && !scr_pat_prototype(x, y, 0, -1))
{
    instance_destroy();
    scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
    exit;
}
