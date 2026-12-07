function scr_dialogue_prepare_rumor()
{
    scr_dialogue_variable_set("IsRumor", false);
    scr_dialogue_variable_set("IsPaidRumor", false);
    
    with (owner)
    {
        if (!instance_is(self, 4563))
            break;
        
        var _is_rumor = scr_npc_get_global_info("rumors_generate");
        
        if (!_is_rumor)
            return false;
        
        if (paidRumor)
            scr_dialogue_variable_set("IsPaidRumor", true);
        
        scr_npc_set_global_info("rumors_generate", false);
        scr_rumors_choose();
        
        if (is_string(rumor_id))
        {
            if (is_string(rumor_line))
                ds_list_insert(news_list, 0, rumor_line);
            else
                ds_list_insert(news_list, 0, string(rumor_id) + " not found");
            
            scr_dialogue_variable_set("IsRumor", true);
            return true;
        }
    }
    
    return false;
}
