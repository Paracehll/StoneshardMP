if (instance_exists(owner))
{
    hit_number = 2;
    
    if (scr_tile_distance_min(owner, target) == 1)
    {
        with (owner)
        {
            scr_atr_calc(id);
            scr_skill_attack("mace");
            diss -= 50;
        }
        
        with (target)
        {
            with (scr_guiAnimation(807, 1, 1, 0))
                scr_set_lt();
        }
    }
}

event_perform_object(o_target_spell, ev_alarm, 0);
