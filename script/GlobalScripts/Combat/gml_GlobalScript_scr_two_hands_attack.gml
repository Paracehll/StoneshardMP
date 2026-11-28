function scr_two_hands_attack(arg0, arg1 = false)
{
    with (o_player)
    {
        if (scr_two_hands_check())
        {
            scr_weapon_slot_equip(4778, true);
            scr_atr_calc_combat();
            force_attack = arg1;
            scr_attack(arg0);
            scr_weapon_slot_equip(4777, true);
            
            if (!arg1)
            {
                with (instance_create_depth(x, y, 0, o_offhand_atack))
                    target = arg0;
            }
            else
            {
                with (instance_create_depth(x, y, 0, o_offhand_atack_skill))
                    target = arg0;
            }
        }
        else
        {
            force_attack = arg1;
            scr_attack(arg0);
        }
        
        force_attack = false;
    }
}
