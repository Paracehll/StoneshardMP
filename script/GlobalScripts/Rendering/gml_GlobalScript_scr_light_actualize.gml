function scr_light_actualize(arg0 = false, arg1 = true)
{
    scr_light_grid_turn_update();
    
    with (o_player)
    {
        scr_unit_light_update();
        
        if (arg0)
        {
            with (scr_instance_exists_in_list(3234))
                event_user(0);
            
            scr_atr_calc();
        }
    }
    
    if (arg1)
    {
        with (o_enemy)
            scr_unit_light_update();
    }
    
    if (arg0)
    {
        with (o_fogrender)
            event_user(2);
    }
}
