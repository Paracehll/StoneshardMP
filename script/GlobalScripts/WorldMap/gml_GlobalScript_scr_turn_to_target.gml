function scr_turn_to_target()
{
    var change = 1;
    
    if (argument_count > 1)
        change = argument[1];
    
    var side;
    
    if (argument[0] == id)
        side = scr_side_point_target(x, y, target.x, target.y);
    else
        side = scr_side_point_target(x, y, argument[0].x, argument[0].y);
    
    var targ_x = argument[0].x + (side[0] * change);
    var targ_y = argument[0].y + (side[1] * change);
    
    with (o_controller)
    {
        scr_collision_clear(newgrid, other.xx / 26, other.yy / 26);
        scr_collision_clear(newgrid, other.x / 26, other.y / 26);
    }
    
    xx = scr_round_cell(targ_x) + 13;
    yy = scr_round_cell(targ_y) + 13;
    diff_x = x - xx;
    diff_y = y - yy;
    is_moving = true;
    scr_setside(argument[0]);
    
    with (o_controller)
        scr_collision_add_enemy(newgrid, other.xx / 26, other.yy / 26);
}
