grid_x = xx div 26;
grid_y = yy div 26;

if (room != r_test)
{
    if (!is_visible_in_fog)
        alarm_time(alarm_visible, 1);
}

if (!object_is(object_index, 3480))
{
    with (o_controller)
        scr_collision_add_enemy(newgrid, other.x div 26, other.y div 26);
}
