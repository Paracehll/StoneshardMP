var path = path_add();
var nearest = scr_nearest_not_self(4080, false);

with (nearest)
{
    astar_add_instances(o_controller.newgrid, 4066, 0);
    
    with (o_barrier)
        event_user(10);
    
    astar_clear_all(o_controller.newgrid);
    astar_clear_all(o_controller.cleangrid);
    
    with (o_doubledoor)
    {
        scr_collision_add(o_controller.newgrid, x / 26, y / 26);
        scr_collision_add(o_controller.newgrid, (x / 26) - 1, y / 26);
        scr_collision_add(o_controller.newgrid, (x / 26) - 1, (y / 26) - 1);
        scr_collision_add(o_controller.newgrid, x / 26, (y / 26) - 1);
    }
    
    astar_grid_path(o_controller.newgrid, path, x, y, other.x, other.y, 0);
    
    for (i = 0; i < (path_get_number(path) - 1); i++)
    {
        var xx = path_get_point_x(path, i);
        var yy = path_get_point_y(path, i);
        instance_create_depth(xx, yy, 0, o_some);
    }
    
    astar_clear_all(o_controller.newgrid);
}

path_delete(path);
