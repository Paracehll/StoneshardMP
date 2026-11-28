diss = 200;
event_user(2);
event_user(1);

if (instance_exists(target))
{
    var _trap_validate = true;
    
    if (object_is_ancestor(target.object_index, o_unit))
    {
        if (!is_player(target))
            _trap_validate = false;
    }
    
    if (_trap_validate)
        scr_noise_produce(scr_noise_trap(), grid_x, grid_y);
    
    if (is_player(target))
        scr_psy_change("MoraleSituational", -3, "trap");
}

locate = 1;
