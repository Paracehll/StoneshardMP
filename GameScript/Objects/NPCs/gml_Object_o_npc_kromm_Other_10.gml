agroCD = 20;

if (state == "transition")
{
    var _is_attack = false;
    
    with (o_brewery_npc)
    {
        if (state == "attack")
            _is_attack = true;
    }
    
    if (_is_attack)
    {
        if (image_yscale == 0)
        {
            scr_invis_disable_npc();
            scr_npc_set_global_info("current_floor", "S1");
        }
    }
}

event_inherited();
