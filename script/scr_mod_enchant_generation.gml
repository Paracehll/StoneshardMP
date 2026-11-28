function scr_mod_enchant_generation()
{
    var _enchant_keys = array_create(0);
    
    for (var i = 0; i < argument_count; i++)
        array_push(_enchant_keys, argument[i]);
    
    var name = ds_map_find_value_ext(data, "idName", "N/A");
    var dur = ds_map_find_value_ext(data, "Duration", -4);
    var max_dur = ds_map_find_value_ext(data, "MaxDuration", -4);
    var _is_quest = ds_map_find_value_ext(data, "is_quest_item", -4);
    var _has_owner = ds_map_find_value_ext(data, "HasOwner", -4);
    var _town = ds_map_find_value_ext(data, "Town", "N/A");
    var _stolen_days = ds_map_find_value_ext(data, "Stolen_Days", -4);
    var _stolen_days_stamp = ds_map_find_value_ext(data, "Stolen_Days_Timestamp", -4);
    var _curse_eff = ds_list_find_value(ds_map_find_value(data, "Curse"), 1);
    __dsDebuggerMapDestroy(data);
    data = -4;
    data = __dsDebuggerMapCreate();
    ds_map_add(data, "arrayPosition", scr_inventory_get_weapon_number(name));
    is_new = true;
    main_parametr = __dsDebuggerListCreate();
    ds_map_add_list(data, "second_damage", __dsDebuggerListCreate());
    ds_map_add_list(data, "general_resists", __dsDebuggerListCreate());
    ds_map_add_list(data, "physical_resists", __dsDebuggerListCreate());
    ds_map_add_list(data, "nature_resists", __dsDebuggerListCreate());
    ds_map_add_list(data, "magic_resists", __dsDebuggerListCreate());
    ds_map_add_list(data, "chance_and_resist", __dsDebuggerListCreate());
    ds_map_add_list(data, "combat", __dsDebuggerListCreate());
    ds_map_add_list(data, "magic", __dsDebuggerListCreate());
    ds_map_add_list(data, "restoration", __dsDebuggerListCreate());
    ds_map_add_list(data, "stealth", __dsDebuggerListCreate());
    empty = false;
    scr_inventory_weapon_get_params();
    var num = ds_map_find_value(data, "arrayPosition");
    slotmap = __dsDebuggerMapCreate();
    common = __dsDebuggerMapCreate();
    rare = __dsDebuggerMapCreate();
    effect = __dsDebuggerMapCreate();
    scr_weapon_prefix_generation("Lifesteal", "Weapon", 2, 5);
    scr_weapon_prefix_generation("Manasteal", "Weapon", 2, 5);
    scr_weapon_prefix_generation("Bleeding_Chance", "Weapon", 2, 5);
    scr_weapon_prefix_generation("Daze_Chance", "Weapon", 2, 5);
    scr_weapon_prefix_generation("Stun_Chance", "Weapon", 2, 5);
    scr_weapon_prefix_generation("Knockback_Chance", "Weapon", 2, 5);
    scr_weapon_prefix_generation("Fire_Damage", "Weapon", 2, 2);
    scr_weapon_prefix_generation("Frost_Damage", "Weapon", 2, 1);
    scr_weapon_prefix_generation("Poison_Damage", "Weapon", 2, 1);
    scr_weapon_prefix_generation("Shock_Damage", "Weapon", 2, 1);
    scr_weapon_prefix_generation("Caustic_Damage", "Weapon", 2, 1);
    scr_weapon_prefix_generation("HP", "Armor", 2, 3);
    scr_weapon_prefix_generation("MP", "Armor", 2, 3);
    scr_weapon_prefix_generation("Health_Restoration", "Armor", 2, 4);
    scr_weapon_prefix_generation("MP_Restoration", "Armor", 2, 2);
    scr_weapon_prefix_generation("Weapon_Damage", "Weapon", 2, 4);
    scr_weapon_prefix_generation("Armor_Damage", "Weapon", 2, 10);
    scr_weapon_prefix_generation("Bodypart_Damage", "Weapon", 2, 10);
    scr_weapon_prefix_generation("Magic_Power", "Weapon", 2, 4);
    scr_weapon_prefix_generation("Skills_Energy_Cost", "Weapon", 2, -4);
    scr_weapon_prefix_generation("Spells_Energy_Cost", "Weapon", 2, -4);
    scr_weapon_prefix_generation("Cooldown_Reduction", "Weapon", 2, -4);
    scr_weapon_prefix_generation("PRR", "Weapon", 1, 3);
    scr_weapon_prefix_generation("Block_Power", "all", 1, 3);
    scr_weapon_prefix_generation("EVS", "Armor", 1, 2);
    scr_weapon_prefix_generation("CTA", "Weapon", 1, 3);
    scr_weapon_prefix_generation("Hit_Chance", "Weapon", 1, 2);
    scr_weapon_prefix_generation("CRT", "Weapon", 1, 3);
    scr_weapon_prefix_generation("CRTD", "Weapon", 1, 8);
    scr_weapon_prefix_generation("FMB", "Weapon", 1, -2);
    scr_weapon_prefix_generation("Armor_Piercing", "Weapon", 1, 4);
    scr_weapon_prefix_generation("Fortitude", "Armor", 1, 5);
    scr_weapon_prefix_generation("Healing_Received", "Armor", 1, 10);
    scr_weapon_prefix_generation("Slashing_Resistance", "Armor", 1, 8);
    scr_weapon_prefix_generation("Piercing_Resistance", "Armor", 1, 8);
    scr_weapon_prefix_generation("Blunt_Resistance", "Armor", 1, 8);
    scr_weapon_prefix_generation("Rending_Resistance", "Armor", 1, 8);
    scr_weapon_prefix_generation("Unholy_Resistance", "Armor", 1, 8);
    scr_weapon_prefix_generation("Stun_Resistance", "Armor", 1, 8);
    scr_weapon_prefix_generation("Knockback_Resistance", "Armor", 1, 8);
    scr_weapon_prefix_generation("Bleeding_Resistance", "Armor", 1, 8);
    scr_weapon_prefix_generation("Physical_Resistance", "Armor", 1, 3);
    scr_weapon_prefix_generation("Nature_Resistance", "Armor", 1, 5);
    scr_weapon_prefix_generation("Magic_Resistance", "Armor", 1, 5);
    scr_weapon_prefix_generation("Pain_Resistance", "Armor", 1, 5);
    Common = UnknownEnum.Value_1;
    Uncommon = UnknownEnum.Value_2;
    Rare = UnknownEnum.Value_3;
    Epic = UnknownEnum.Value_4;
    Curse = UnknownEnum.Value_5;
    Unique = UnknownEnum.Value_6;
    Treasure = UnknownEnum.Value_7;
    var tech = __dsDebuggerMapCreate();
    ds_map_add(tech, string(Common), 16777215);
    ds_map_add(tech, string(Uncommon), make_colour_rgb(89, 219, 76));
    ds_map_add(tech, string(Rare), make_colour_rgb(76, 127, 255));
    ds_map_add(tech, string(Epic), make_colour_rgb(255, 183, 43));
    ds_map_add(tech, string(Curse), make_colour_rgb(130, 72, 88));
    ds_map_add(tech, string(Unique), make_colour_rgb(130, 72, 188));
    ds_map_add(tech, string(Treasure), make_colour_rgb(229, 193, 85));
    var _char_num = array_length(_enchant_keys);
    
    for (var i = 0; i < _char_num; i++)
    {
        var _key = _enchant_keys[i];
        var _char = ds_map_find_value(effect, _key);
        var X = random_range(5, 10);
        var k_curse;
        
        if (!is_undefined(_curse_eff))
            k_curse = 1.3;
        else
            k_curse = 1;
        
        if (!__is_undefined(_char))
            _char = ceil(_char * k_curse);
        else
            _char = ceil(X * k_curse);
        
        var stat_name = _key;
        var full_name;
        
        if (_char >= 0)
            full_name = stat_name + " +" + string(_char) + scr_atr_percent(stat_name);
        else
            full_name = stat_name + " " + string(_char) + scr_atr_percent(stat_name);
        
        ds_map_add(data, "Char" + string(i), full_name);
        var existValue = ds_map_find_value(data, _key);
        
        if (__is_undefined(existValue))
            ds_map_add(data, string(_key), _char);
        else
            ds_map_replace(data, string(_key), real(_char) + real(existValue));
        
        if (i == 0)
            ds_map_add(data, "key", _key);
    }
    
    curse_list = __dsDebuggerListCreate();
    
    if (is_undefined(_curse_eff))
    {
        if (_char_num > 1)
            quality = Rare;
        else
            quality = Uncommon;
        
        ds_map_add(data, "cursedQuality", -4);
        ds_map_add_list(data, "Curse", curse_list);
        ds_map_add(data, "is_cursed", false);
    }
    else
    {
        quality = Curse;
        
        if (_char_num > 1)
            ds_map_add(data, "cursedQuality", Rare);
        else
            ds_map_add(data, "cursedQuality", Uncommon);
        
        var _key = script_get_name(_curse_eff);
        ds_list_add(curse_list, _key);
        ds_list_add(curse_list, _curse_eff);
        
        if (instance_exists(o_player))
        {
            script_execute(_curse_eff);
            scr_atr_calc(5376);
        }
        
        ds_map_add(data, ds_list_find_value(curse_list, 2), ds_list_find_value(curse_list, 3));
        ds_map_add_list(data, "Curse", curse_list);
        ds_map_replace(data, "is_cursed", true);
    }
    
    ds_map_add(data, "Suffix", string(quality) + " " + type);
    ds_map_add(data, "Colour", ds_map_find_value(tech, string(quality)));
    ds_map_add(data, "LVL", LVL);
    ds_map_add(data, "Num", num);
    ds_map_add(data, "quality", quality);
    __dsDebuggerMapDestroy(effect);
    effect = -4;
    __dsDebuggerMapDestroy(common);
    common = -4;
    __dsDebuggerMapDestroy(slotmap);
    slotmap = -4;
    __dsDebuggerMapDestroy(rare);
    rare = -4;
    __dsDebuggerMapDestroy(tech);
    tech = -4;
    event_user(1);
    
    if (_is_quest != -4)
        ds_map_replace(data, "is_quest_item", _is_quest);
    
    if (_has_owner != -4)
        scr_item_crime_transfer(_has_owner, _town, _stolen_days, _stolen_days_stamp);
    
    event_user(7);
    identified = true;
    ds_map_replace(data, "identified", identified);
    sh_diss = 200;
    ds_map_replace(data, "MaxDuration", max_dur);
    ds_map_replace(data, "Duration", dur);
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2,
    Value_3,
    Value_4,
    Value_5,
    Value_6,
    Value_7
}
