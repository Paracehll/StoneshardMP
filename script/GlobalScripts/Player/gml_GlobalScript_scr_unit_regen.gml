function scr_unit_regen(arg0 = 1, arg1 = 1, arg2 = true)
{
    if (!ai_is_on && arg2)
        exit;
    
    var is_rewind = state == "entrance_rewind";
    
    if (in_battle == 0 || is_rewind)
    {
        if (HP < max_hp)
        {
            if (ds_list_empty(lock_regen))
            {
                Health_Restoration_Bar += Health_Restoration;
                
                if (Health_Restoration_Bar >= 100)
                {
                    var dhp = ceil(0.05 * max_hp);
                    scr_restore_hp(id, dhp * arg0);
                    Health_Restoration_Bar -= 100;
                }
                
                if (HP_turn > 0)
                    scr_restore_hp(id, HP_turn);
                else if (HP_turn < 0)
                    scr_pure_damage(-4, id, HP_turn);
            }
        }
    }
    
    if (MP < max_mp)
    {
        if (ds_list_empty(lock_mana_regen))
        {
            MP_Restoration_Bar += MP_Restoration;
            
            if (MP_Restoration_Bar >= 100)
            {
                scr_restore_mp(id, 0.05 * max_mp * arg1);
                MP_Restoration_Bar -= 100;
            }
            
            if (MP_turn != 0)
                scr_restore_mp(id, MP_turn);
        }
    }
}
