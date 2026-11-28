if (instance_exists(o_weapon_slot_parent))
{
    var _id = id;
    scr_weapon_slot_equip(slot, true);
    var hit;
    
    with (o_player)
    {
        force_attack = true;
        
        if (other.play_animation)
            scr_skill_hit(other.play_animation);
        
        scr_atr_calc_combat();
        
        if (other.attack_mod)
        {
            with (other.owner)
                event_user(15);
        }
        
        hit = scr_attack(other.target);
        force_attack = false;
    }
    
    with (owner)
        is_hit = hit;
    
    scr_weapon_slot_equip(4777, true);
    
    with (o_player)
        scr_atr_calc_combat();
    
    with (o_db_crowdcontrol)
    {
        if (target != other.target)
            event_user(4);
        else if (!first_turn && _id.crowdcontrol_set_turn)
            is_attack = true;
    }
}

if (destroy_after_hit)
{
    with (owner)
        instance_destroy();
}
else
{
    with (owner)
    {
        alarm[0] = alarm0_delay_offhand_skill;
        
        if (other.event_call)
            event_user(0);
    }
}

instance_destroy();
