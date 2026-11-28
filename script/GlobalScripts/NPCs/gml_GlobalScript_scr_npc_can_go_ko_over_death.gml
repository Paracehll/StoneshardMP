function scr_npc_can_go_ko_over_death(arg0)
{
    with (arg0)
    {
        var _isSaveLocation = scr_isSafeLocation();
        
        if ((_isSaveLocation && scr_globaltile_get("has_crime")) || scr_npc_get_global_info("is_quest") || scr_instance_exists_in_list(1913) || is_quest)
            return true;
        
        if (instance_is(self, 3159) && !scr_dialogue_complete("__blacktablet_priestdead_flag"))
            return true;
    }
    
    return false;
}
