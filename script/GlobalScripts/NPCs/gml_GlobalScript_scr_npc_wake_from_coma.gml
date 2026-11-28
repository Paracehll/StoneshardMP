function scr_npc_wake_from_coma(arg0, arg1 = 1)
{
    with (arg0)
    {
        var _buff = scr_instance_exists_in_list(5921, buffs);
        
        if (state == "KO" || instance_exists(_buff))
        {
            instance_destroy(_buff);
            HP = max(1, round(max_hp * arg1));
            
            if (state == "KO")
            {
                state = "idle";
                time_when_target_out_VSN = 10;
                scr_update_FSM_NPC();
                event_user(0);
            }
            
            return true;
        }
    }
    
    return false;
}
