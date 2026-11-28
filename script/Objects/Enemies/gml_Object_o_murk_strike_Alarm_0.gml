if (instance_exists(owner) && instance_exists(target))
{
    turn_count = scr_tile_distance_min(owner, target);
    xx = scr_round_cell(owner.x);
    yy = scr_round_cell(owner.y);
    
    if (turn_count > 1 && ds_list_empty(owner.lock_turn))
    {
        with (owner)
        {
            scr_setside(other.target);
            scr_movementDust(choose(1661, 7069, 13196));
            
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
                scr_skill_hit(12144, image_xscale);
                scr_skill_attack();
            }
        }
        
        with (owner)
        {
            spr = default_sprite;
            sprite_index = spr;
        }
        
        event_inherited();
    }
}
else
{
    event_inherited();
}
