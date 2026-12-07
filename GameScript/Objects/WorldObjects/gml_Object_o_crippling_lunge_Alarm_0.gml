if (instance_exists(owner) && instance_exists(target))
{
    turn_count = scr_tile_distance_min(owner, target);
    xx = scr_round_cell(owner.x);
    yy = scr_round_cell(owner.y);
    
    if (!is_execute)
    {
        scr_skill_call_buff(6067, owner);
        is_execute = true;
    }
    
    if (turn_count > 1 && ds_list_empty(owner.lock_turn))
    {
        with (owner)
        {
            scr_movementDust();
            
            if (!scr_one_path_move(other.target, true, id))
                instance_destroy(other.id);
        }
        
        alarm[0] = 2;
    }
    else if (turn_count == 1)
    {
        with (owner)
        {
            with (other.target)
            {
                with (scr_guiAnimation(676, 1, 1, 0))
                    scr_set_lt();
            }
            
            scr_hit_deformation(other.target, 5660);
            scr_audio_play_at(2008);
        }
        
        scr_skill_set_alarm(1, 10, id, 1, owner);
    }
    else
    {
        event_inherited();
    }
}
else
{
    event_inherited();
}
