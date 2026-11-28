function scr_npc_lines_denbrie_stwaldbridge_master_check_spells()
{
    var _count = 0;
    
    with (o_skill)
    {
        if (instance_is(owner, 5376) && class == "spell")
        {
            _count++;
            
            if (_count >= 2)
                return true;
        }
    }
    
    return false;
}

function scr_npc_lines_denbrie_stwaldbridge_master_check_official()
{
    with (o_npc_official_denbrie)
    {
        if (state != "transition")
            return true;
    }
    
    return false;
}
