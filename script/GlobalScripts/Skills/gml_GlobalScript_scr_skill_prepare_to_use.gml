function scr_skill_prepare_to_use(arg0)
{
    if (arg0)
    {
        yscale = 1;
        
        if (lock_movement)
        {
            with (o_player)
                lock_movement = true;
        }
        
        event_user(3);
        event_user(5);
        
        if (is_disposable)
        {
            is_activate = false;
            global.skill_activate = false;
            
            with (o_skill_aoe_zone)
            {
                if (is_player(main_owner))
                {
                    if (collision_point(x, y, o_aoe_range, 0, 0))
                        is_execute = true;
                }
            }
            
            with (o_aoe_range)
                instance_destroy();
            
            with (o_skill_tile_indicator)
                instance_destroy();
        }
    }
    else
    {
        scr_skill_denied();
    }
}
