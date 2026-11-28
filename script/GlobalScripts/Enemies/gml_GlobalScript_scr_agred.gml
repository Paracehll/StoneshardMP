function scr_agred()
{
    if (HP <= 0)
        return 0;
    
    if (!object_is_ancestor(object_index, o_enemy))
        return 0;
    
    if (!ai_is_on)
        return 0;
    
    if (state != "attack")
    {
        if (argument_count >= 1)
        {
            alarmPercent = argument[0];
            
            if (state == "threat")
                scr_threat_end();
        }
        
        if (alarmPercent == 100)
        {
            script_execute(scr_enemy_choose_state_new);
            skip_turn = false;
            
            if (state == "attack")
            {
                event_user(7);
                return true;
            }
        }
    }
    
    return false;
}
