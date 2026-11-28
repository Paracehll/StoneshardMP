if (instance_exists(owner) && instance_exists(target) && !scr_instance_exists_in_list(5922, owner.buffs))
{
    turn_count = scr_tile_distance(owner, target);
    xx = scr_round_cell(owner.x);
    yy = scr_round_cell(owner.y);
    var _turn = 0;
    
    if (!is_player(owner))
    {
        if (scr_pat_prototype(target.x, target.y))
            _turn = 1;
    }
    
    if (turn_count > _turn && ds_list_empty(owner.lock_turn))
    {
        with (owner)
        {
            scr_movementDust();
            
            if (!scr_one_path_move(other.target, true, id))
                instance_destroy(other.id);
        }
        
        alarm[0] = 4;
    }
    else
    {
        var _count = 0;
        
        with (o_unit)
        {
            if (id != other.owner.id && scr_tile_distance(id, other.owner) == 1)
                _count++;
        }
        
        if (_count > 0)
        {
            scr_temp_incr_atr("CTA", 15, 2, owner, owner);
            scr_temp_incr_atr("EVS", 15, 2, owner, owner);
        }
        
        with (o_player)
            event_user(5);
        
        with (o_fogrender)
            event_user(2);
        
        event_inherited();
    }
}
else
{
    event_inherited();
}
