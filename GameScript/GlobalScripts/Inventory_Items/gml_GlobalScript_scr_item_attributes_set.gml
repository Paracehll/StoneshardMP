function scr_item_attributes_set(arg0, arg1 = idName)
{
    var _selfId = idName;
    idName = arg1;
    
    if (arg0)
    {
        ds_map_replace(data, "Range", scr_weapon_array_get_simple("Rng"));
        scr_inv_damage_parse("Slashing_Damage");
        scr_inv_damage_parse("Piercing_Damage");
        scr_inv_damage_parse("Blunt_Damage");
        scr_inv_damage_parse("Rending_Damage");
        scr_inv_damage_parse("Fire_Damage");
        scr_inv_damage_parse("Frost_Damage");
        scr_inv_damage_parse("Poison_Damage");
        scr_inv_damage_parse("Shock_Damage");
        scr_inv_damage_parse("Caustic_Damage");
        scr_inv_damage_parse("Arcane_Damage");
        scr_inv_damage_parse("Unholy_Damage");
        scr_inv_damage_parse("Sacred_Damage");
        scr_inv_damage_parse("Psionic_Damage");
        var _dmg = 0;
        var _main_parametr_list = ds_map_find_value(data, "Main");
        var _size = ds_list_size(_main_parametr_list);
        
        for (var i = 1; i < _size; i += 2)
            _dmg += ds_list_find_value(_main_parametr_list, i);
        
        ds_map_replace(data, "DMG", _dmg);
        scr_weapon_array_get("Bodypart_Damage");
        scr_weapon_array_get("Rng", 1);
        scr_weapon_array_get("Bleeding_Chance");
        scr_weapon_array_get("Daze_Chance");
        scr_weapon_array_get("Stun_Chance");
        scr_weapon_array_get("Knockback_Chance");
        scr_weapon_array_get("Immob_Chance");
        scr_weapon_array_get("Stagger_Chance");
    }
    else
    {
        scr_weapon_array_get("Physical_Resistance");
        scr_weapon_array_get("Nature_Resistance");
        scr_weapon_array_get("Magic_Resistance");
        scr_weapon_array_get("Slashing_Resistance");
        scr_weapon_array_get("Piercing_Resistance");
        scr_weapon_array_get("Blunt_Resistance");
        scr_weapon_array_get("Rending_Resistance");
        scr_weapon_array_get("Fire_Resistance");
        scr_weapon_array_get("Frost_Resistance");
        scr_weapon_array_get("Poison_Resistance");
        scr_weapon_array_get("Shock_Resistance");
        scr_weapon_array_get("Caustic_Resistance");
        scr_weapon_array_get("Arcane_Resistance");
        scr_weapon_array_get("Unholy_Resistance");
        scr_weapon_array_get("Sacred_Resistance");
        scr_weapon_array_get("Psionic_Resistance");
        scr_weapon_array_get("Bleeding_Resistance");
        scr_weapon_array_get("Stun_Resistance");
        scr_weapon_array_get("Knockback_Resistance");
        scr_weapon_array_get("Pain_Resistance");
        scr_weapon_array_get("Weapon_Damage");
        scr_weapon_array_get("Received_XP");
        scr_weapon_array_get("Fortitude");
        scr_weapon_array_get("VSN");
        var _ABS = 0;
        var _Def = scr_weapon_array_get_simple("DEF");
        var _main_parametr_list = ds_map_find_value(data, "Main");
        __dsDebuggerListClear(_main_parametr_list);
        _Def += _ABS;
        
        if (_Def > 0)
        {
            var _percent = 0;
            _Def += irandom_range(_percent * _Def, -_percent * _Def);
            ds_list_add(_main_parametr_list, "DEF", _Def);
        }
        
        ds_map_replace(data, "DEF", _Def);
    }
    
    scr_weapon_array_get("PRR");
    scr_weapon_array_get("Block_Power");
    scr_weapon_array_get("Hit_Chance");
    scr_weapon_array_get("CRT");
    scr_weapon_array_get("EVS");
    scr_weapon_array_get("CRTD");
    scr_weapon_array_get("CTA");
    scr_weapon_array_get("FMB");
    scr_weapon_array_get("Damage_Received");
    scr_weapon_array_get("Damage_Returned");
    scr_weapon_array_get("Miscast_Chance");
    scr_weapon_array_get("Miracle_Chance");
    scr_weapon_array_get("Miracle_Power");
    scr_weapon_array_get("MP");
    scr_weapon_array_get("MP_Restoration");
    scr_weapon_array_get("Skills_Energy_Cost");
    scr_weapon_array_get("Spells_Energy_Cost");
    scr_weapon_array_get("Cooldown_Reduction");
    scr_weapon_array_get("Magic_Power");
    scr_weapon_array_get("Pyromantic_Power");
    scr_weapon_array_get("Geomantic_Power");
    scr_weapon_array_get("Venomantic_Power");
    scr_weapon_array_get("Cryomantic_Power");
    scr_weapon_array_get("Electromantic_Power");
    scr_weapon_array_get("Arcanistic_Power");
    scr_weapon_array_get("Astromantic_Power");
    scr_weapon_array_get("Psimantic_Power");
    scr_weapon_array_get("Health_Restoration");
    scr_weapon_array_get("Healing_Received");
    scr_weapon_array_get("Lifesteal");
    scr_weapon_array_get("Manasteal");
    scr_weapon_array_get("Hunger_Resistance");
    scr_weapon_array_get("Crit_Avoid");
    scr_weapon_array_get("Fatigue_Gain");
    scr_weapon_array_get("Block_Recovery");
    scr_weapon_array_get("max_hp");
    scr_weapon_array_get("HP");
    scr_weapon_array_get("Health_Restoration");
    scr_weapon_array_get("Armor_Piercing");
    scr_weapon_array_get("Armor_Damage");
    scr_weapon_array_get("Bonus_Range");
    scr_weapon_array_get("Abilities_Energy_Cost");
    idName = _selfId;
}
