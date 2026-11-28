if (instance_exists(owner) && instance_exists(target))
{
    turn_count = scr_tile_distance_min(owner, target);
    xx = scr_round_cell(owner.x);
    yy = scr_round_cell(owner.y);
    
    if (turn_count > 1 && ds_list_empty(owner.lock_turn))
    {
        with (owner)
        {
            scr_movementDust();
            scr_audio_play_at(2057);
            
            if (!scr_one_path_move(other.target, true, id))
                instance_destroy(other.id);
        }
        
        alarm[0] = 2;
    }
    else if (turn_count == 1)
    {
        with (owner)
        {
            scr_skill_hit(16355, image_xscale);
            var hit = scr_skill_attack();
            scr_audio_play_at(2536);
        }
        
        event_inherited();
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
