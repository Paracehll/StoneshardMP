if (instance_exists(counterattack_target) && ds_list_empty(lock_attack) && scr_tile_distance_min(id, counterattack_target) == 1)
{
    if (is_player())
    {
        if (scr_two_hands_check())
        {
            scr_weapon_slot_equip(4778, true);
            scr_atr_calc_combat();
            force_attack = true;
            scr_attack(counterattack_target, true);
            force_attack = false;
            scr_weapon_slot_equip(4777, true);
            
            with (instance_create_depth(x, y, 0, o_offhand_atack))
            {
                target = other.counterattack_target;
                is_counterattack = true;
            }
        }
        else
        {
            force_attack = true;
            scr_atr_calc_combat();
            scr_attack(counterattack_target, true);
            force_attack = false;
            global.contrattack = false;
        }
    }
    else
    {
        force_attack = true;
        scr_atr_calc_combat();
        scr_attack(counterattack_target, true);
        force_attack = false;
        global.contrattack = false;
    }
}
else
{
    global.contrattack = false;
}
