function scr_enemy_swap(arg0, arg1 = false)
{
    var _x = x;
    var _y = y;
    var _target_x = arg0.x;
    var _target_y = arg0.y;
    
    if (ds_list_empty(lock_turn) && ds_list_empty(arg0.lock_turn) && unit_can_swap && arg0.unit_can_swap)
    {
        if ((((state == "flee" && arg0.state != "flee") || (state != "flee" && arg0.state == "flee") || (HP > (max_hp * 0.25) && arg0.HP < (arg0.max_hp * 0.25)) || (!is_shoot && arg0.is_shoot) || (state == "move_to_work" && arg0.state == "move_to_work")) && (is_turn_swap && arg0.is_turn_swap)) || arg1)
        {
            scr_change_coordinat(arg0.x, arg0.y, id);
            scr_change_coordinat(_x, _y, arg0);
            is_turn_swap = false;
            arg0.is_turn_swap = false;
            ds_grid_set_ext(o_controller.posgrid, xx div 26, yy div 26, id);
            scr_collision_add_enemy(o_controller.newgrid, xx div 26, yy div 26);
            ds_grid_set_ext(o_controller.posgrid, arg0.xx div 26, arg0.yy div 26, arg0);
            scr_collision_add_enemy(o_controller.newgrid, arg0.xx div 26, arg0.yy div 26);
            return true;
        }
    }
    
    return false;
}
