if (!instance_exists(owner))
    exit;

if (is_open)
{
    __dsDebuggerMapClear(data);
    
    if (is_enemy_skill || scr_two_hands_check())
    {
        if (owner.HP < (owner.max_hp * 0.6))
        {
            ds_map_add(data, "Mainhand_Efficiency", 20);
            ds_map_add(data, "Offhand_Efficiency", 20);
            ds_map_add(data, "CRT", 3);
            
            if (owner.HP < (owner.max_hp * 0.4))
            {
                ds_map_replace(data, "CRT", 10);
                ds_map_add(data, "CTA", 15);
                ds_map_add(data, "Crit_Avoid", 15);
            }
        }
    }
}

event_inherited();
