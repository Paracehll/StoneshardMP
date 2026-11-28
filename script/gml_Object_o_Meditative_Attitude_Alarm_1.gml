if (is_activate)
{
    if (instance_exists(o_player))
    {
        if (!instance_exists(o_close_panel) && !instance_exists(o_journal) && !instance_exists(o_globalmap))
        {
            with (o_b_pikemanstance)
            {
                if (is_player(target))
                    instance_destroy();
            }
            
            scr_global_turn();
            
            with (o_player)
                alarm[1] = 2;
        }
        
        alarm[1] = 12;
    }
}
