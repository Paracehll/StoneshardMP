if (scr_pat_prototype(x, y, -1, 0) || scr_pat_prototype(x, y, 1, 0))
{
    astar_add_instances(o_controller.newgrid, id, 1);
    astar_add_instances(o_controller.cleangrid, id, 1);
}
else
{
    instance_destroy();
}
