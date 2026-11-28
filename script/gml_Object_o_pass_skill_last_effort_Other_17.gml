if (is_open && instance_exists(owner))
{
    __dsDebuggerMapClear(data);
    
    if (owner.HP <= (owner.max_hp * 0.8) || owner.MP <= (owner.max_mp * 0.8))
    {
        var _miss_mp, _miss_hp, _debuff_count;
        
        with (owner)
        {
            _miss_hp = scr_percent_hp(0.2);
            _miss_mp = scr_percent_mp(0.2);
            _debuff_count = scr_instance_in_list(5902, buffs, false);
            _miss_hp = math_floor(_miss_hp);
            _miss_mp = math_floor(_miss_mp);
        }
        
        ds_map_add(data, "Cooldown_Reduction", -5 * _miss_mp);
        ds_map_add(data, "Abilities_Energy_Cost", -10 * _miss_mp);
        ds_map_add(data, "Weapon_Damage", 5 * _miss_hp);
        ds_map_add(data, "Hit_Chance", 5 * _miss_hp);
        var _debuff_resistance = 5 * _debuff_count;
        ds_map_add(data, "Fortitude", _debuff_resistance);
        ds_map_add(data, "Bleeding_Resistance", _debuff_resistance);
        ds_map_add(data, "Stun_Resistance", _debuff_resistance);
        ds_map_add(data, "Knockback_Resistance", _debuff_resistance);
    }
}

event_inherited();
