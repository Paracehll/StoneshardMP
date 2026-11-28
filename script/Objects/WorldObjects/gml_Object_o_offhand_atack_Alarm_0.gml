if (instance_exists(o_weapon_slot_parent))
{
    scr_weapon_slot_equip(4780, true);
    
    with (o_player)
        scr_atr_calc_combat();
    
    with (o_player)
    {
        if (other.is_counterattack)
        {
            force_attack = true;
            global.contrattack = false;
        }
        
        is_offhand_attack = true;
        
        if (scr_tile_distance_min(id, other.target) == 1)
            scr_attack(other.target, other.is_counterattack);
        
        is_offhand_attack = false;
        force_attack = false;
    }
    
    scr_weapon_slot_equip(4777, true);
    
    with (o_player)
        scr_atr_calc_combat();
    
    with (o_db_crowdcontrol)
    {
        if (target != other.target)
            event_user(4);
        else
            is_attack = true;
    }
}

instance_destroy();
