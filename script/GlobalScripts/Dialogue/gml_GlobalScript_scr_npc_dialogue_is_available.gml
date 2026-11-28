function scr_npc_dialogue_is_available(arg0)
{
    with (arg0)
    {
        if (instance_is(self, 4575))
            return true;
        
        if (instance_is(self, 3804) && is_unit_o_NPC_like && is_string(dialog_id) && can_talk)
        {
            if (is_method(dialog_start_condition))
            {
                if (!dialog_start_condition())
                    return false;
            }
            
            return true;
        }
    }
    
    return false;
}
