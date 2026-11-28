if (instance_exists(owner) && instance_exists(target))
{
    scr_skill_call_buff(6068, owner);
    var _hit;
    
    with (owner)
    {
        _hit = scr_skill_attack("mace");
        scr_hit_deformation(other.target, 5660);
        
        if (is_player())
        {
            var _kd = 0;
            
            with (o_skill_armor_break_ico)
                _kd = scr_get_value_Dmap(skill, "KD");
            
            scr_skill_category_change_KD(5815, 2);
            
            with (o_skill_armor_break_ico)
                scr_set_kd(skill, "KD", _kd);
        }
        else
        {
            scr_skill_category_change_KD_enemy(id, -2, "mace", "Armor_Break");
        }
    }
    
    if (_hit && owner.is_deal_damage)
    {
        var _damage_rec = 5 + (0.5 * owner.PRC);
        var _knockback_res = -(5 + (0.5 * owner.AGL));
        
        with (target)
        {
            scr_temp_effect_update(other.object_index, id, "Damage_Received", _damage_rec, 3);
            scr_temp_effect_update(other.object_index, id, "Knockback_Resistance", _knockback_res, 3);
        }
    }
    
    event_inherited();
}
else
{
    event_inherited();
}
