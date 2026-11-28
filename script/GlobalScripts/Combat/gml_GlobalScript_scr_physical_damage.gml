function scr_physical_damage(arg0, arg1, arg2, arg3)
{
    if (!instance_exists(arg0))
        return 0;
    
    var _is_unit = object_is_ancestor(arg0.object_index, o_unit);
    var _is_player = is_player();
    var _target_is_player = is_player(arg0);
    
    if (_is_unit)
    {
        if (_target_is_player)
        {
            if (arg1 > (arg0.max_hp * 0.25))
                scr_random_speech("healthLoss");
        }
        
        if (id != arg0)
        {
            scr_lifesteal(arg1, arg0);
            scr_manasteal(arg1, arg0);
        }
        
        if (arg1 && on_damage_method != -4)
            on_damage_method(arg0);
    }
    
    scr_simple_damage(arg0, arg1);
    
    if (arg0.HP < 1)
    {
        if (_is_unit)
        {
            scr_skill_call_passive(6634);
            
            if (_is_player)
            {
                with (o_player)
                {
                    if (scr_instance_exists_in_list(5972) || scr_instance_exists_in_list(5978))
                        scr_steam_achivment("I_Have_No_Arms_And_I_Must_Kill");
                }
            }
        }
        else if (_is_player && object_is_ancestor(arg0.object_index, o_door_parent))
        {
            scr_random_speech("doorDestroyed");
        }
    }
    
    scr_damage_info(arg0, arg1, arg3 && arg1 > 1);
    
    if (arg3 && arg1 >= 1)
        scr_audio_play_at(choose(1398, 1399), 130);
}
