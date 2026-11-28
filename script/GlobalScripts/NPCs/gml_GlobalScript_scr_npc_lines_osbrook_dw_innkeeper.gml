function scr_npc_lines_osbrook_dw_innkeeper_give_rumor()
{
    with (owner)
    {
        rumor_id = scr_rumors_choose("Monster", 16, true);
        
        if (!__is_undefined(rumor_id))
            scr_rumors_open(id);
    }
}

function scr_npc_lines_osbrook_dw_innkeeper_check_npc()
{
    with (o_NPC)
    {
        if (occupation == "official" && state != "transition")
            return true;
    }
    
    return false;
}
