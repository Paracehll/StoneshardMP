function scr_skill_kd_done(arg0, arg1)
{
    return -4;
}

function scr_skill_mute_damage(arg0)
{
    var _buff = -4;
    
    if (object_is_ancestor(object_index, o_enemy))
        _buff = scr_instance_exists_in_list(3045);
    else if (instance_exists(o_player))
        _buff = scr_instance_exists_in_list(3045, o_player.buffs);
    
    if (_buff)
    {
        with (_buff)
        {
            MPcost = arg0;
            event_user(4);
        }
    }
}
