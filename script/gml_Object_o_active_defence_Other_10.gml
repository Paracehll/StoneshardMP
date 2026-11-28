if (instance_exists(owner) && instance_exists(target))
{
    var hit = 0;
    var _dur = 2;
    var _body = "";
    
    if (target.object_index != o_skill_aoe_zone)
    {
        with (owner)
        {
            hit = scr_skill_attack("any");
            
            with (other.target)
                diss += 100;
            
            scr_atr_calc_combat();
        }
        
        scr_skill_create_impact(target.x, target.y);
        
        if (is_player(owner))
            _body = scr_body_get_weight();
        else
            _body = owner.Armor_Type;
        
        if (_body == "Light")
            _dur = 3;
        
        if (owner.attack_result != "miss" && target.HP > 0)
        {
            scr_temp_effect_update(object_index, target, "Weapon_Damage", -20, _dur);
            scr_temp_effect_update(object_index, target, "FMB", 20, _dur);
            scr_temp_effect_update(object_index, target, "Hit_Chance", -5, _dur);
            
            if (_body == "Medium")
            {
                scr_temp_effect_update(object_index, target, "Stun_Resistance", -15, _dur);
                scr_temp_effect_update(object_index, target, "Knockback_Resistance", -15, _dur);
                scr_temp_effect_update(object_index, target, "Crit_Avoid", -15, _dur);
            }
            else if (_body == "Heavy")
            {
                scr_restore_mp(owner, (math_round(-5 + owner.WIL) * owner.max_mp) / 100, scr_actionsLogGetName(id));
                scr_temp_incr_atr("MP_Restoration", 6, 5, owner, owner);
            }
        }
    }
    
    event_inherited();
}
