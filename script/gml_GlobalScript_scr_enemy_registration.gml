function scr_enemy_registration()
{
    if (!instance_exists(o_controller))
        return false;
    
    var _x = x / 26;
    var _y = y / 26;
    ds_grid_set(o_controller.posgrid, _x, _y, id);
    scr_collision_add_enemy(o_controller.newgrid, _x, _y);
    event_user(5);
}
