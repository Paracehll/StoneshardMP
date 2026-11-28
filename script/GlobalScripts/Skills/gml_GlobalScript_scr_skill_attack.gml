function scr_skill_attack()
{
    var _type = "dualWielding";
    var hit = 0;
    
    if (argument_count > 0)
        _type = argument[0];
    
    var _isPlayer = is_player();
    force_attack = true;
    is_aoe_attack = other.object_index == o_skill_aoe_zone;
    
    if (_type == "noWeapon" || _type == "shield")
    {
        if (_isPlayer)
        {
            with (o_weapon_slot_parent)
            {
                with (children)
                {
                    if (type != _type)
                    {
                        equipped = false;
                        equipped_id = -4;
                        equipped_highlight_alpha = 0;
                    }
                }
            }
            
            scr_atr_calc_combat();
            
            with (other.id)
                event_user(15);
            
            if (_isPlayer && other.category == "weapon")
                scr_skill_right_on_target(1);
            
            hit = scr_attack(other.target, false, true);
            scr_weapon_slot_equip(4777, true);
        }
        else
        {
            var _weapon = weapon;
            weapon = "";
            scr_enemy_damage_reset();
            
            with (other.id)
                event_user(15);
            
            hit = scr_attack(other.target, false, true);
            weapon = _weapon;
            scr_enemy_damage_load();
        }
    }
    else if (_isPlayer && scr_two_hands_check())
    {
        if (_type != "dualWielding")
        {
            if (scr_is_weapon_type(_type) || _type == "any")
                scr_weapon_slot_equip(4778, true);
            else if (scr_is_right_hand_type(_type))
                scr_weapon_slot_equip(4780, true);
            
            scr_atr_calc_combat();
            
            with (other.id)
                event_user(15);
            
            if (_isPlayer && other.category == "weapon")
                scr_skill_right_on_target(1);
            
            hit = scr_attack(other.target, false, true);
            scr_weapon_slot_equip(4777, true);
        }
        else
        {
            scr_weapon_slot_equip(4778, true);
            scr_atr_calc_combat();
            var targ = other.target;
            
            with (other)
                event_user(15);
            
            if (_isPlayer && other.category == "weapon")
                scr_skill_right_on_target(1);
            
            hit = scr_attack(targ, false, true);
            var _owner = other.id;
            scr_weapon_slot_equip(4777, true);
            
            with (instance_create_depth(x, y, 0, o_offhand_atack_skill))
            {
                target = targ;
                owner = _owner;
            }
        }
    }
    else
    {
        with (other.id)
            event_user(15);
        
        if (_isPlayer && other.category == "weapon")
            scr_skill_right_on_target(1);
        
        hit = scr_attack(other.target, false, true);
    }
    
    force_attack = false;
    is_aoe_attack = false;
    var _target = other.target;
    
    if (is_player(_target))
        _target = 5376;
    
    with (o_db_gaping_wound)
    {
        if (target == _target)
            event_user(4);
    }
    
    if (__is_undefined(hit))
        hit = 0;
    
    if (_isPlayer && global.is_attack_spell && attack_result != "miss" && attack_result != "fumble")
    {
        global.is_attack_spell = false;
        
        if (scr_atr("classKey") == "Agemon" && scr_instance_exists_in_list(6052))
            scr_random_speech("attackMagicBuffLeo");
    }
    
    return hit;
}
