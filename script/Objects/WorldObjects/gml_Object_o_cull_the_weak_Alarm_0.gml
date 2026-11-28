if (instance_exists(owner) && instance_exists(target) && !scr_instance_exists_in_list(5922, owner.buffs))
{
    turn_count = scr_tile_distance_min(owner, target);
    xx = scr_round_cell(owner.x);
    yy = scr_round_cell(owner.y);
    
    if (turn_count > 1 && ds_list_empty(owner.lock_turn))
    {
        with (owner)
        {
            scr_movementDust();
            
            if (!scr_one_path_move(other.target, true, id))
                instance_destroy(other.id);
        }
        
        alarm[0] = 3;
    }
    else
    {
        if (turn_count == 1)
        {
            with (owner)
            {
                scr_skill_hit(6940);
                scr_audio_play_at(2214);
                scr_skill_attack();
            }
        }
        
        if (is_player(owner))
        {
            with (o_player)
                event_user(5);
            
            with (o_fogrender)
                event_user(2);
        }
        
        event_inherited();
    }
}
else
{
    event_inherited();
}
