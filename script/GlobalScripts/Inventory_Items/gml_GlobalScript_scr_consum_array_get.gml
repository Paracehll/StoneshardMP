function scr_consum_array_get()
{
    var value = idName + " notId";
    var array = global.consum_csv;
    
    if (num != 0)
    {
        if (argument_count < 3)
        {
            var is_duration = false;
            
            if (argument_count > 1)
                is_duration = argument[1];
            
            var _len = array_length_2d(array, num);
            
            for (var i = 0; i < _len; i++)
            {
                if (array[0][i] == argument[0])
                {
                    value = string_to_real(array[num][i]);
                    
                    if (abs(value) != 0)
                    {
                        scr_consum_set_attribute(argument[0], value, is_duration);
                        break;
                    }
                }
            }
        }
        else if (argument_count == 3)
        {
            var _len = array_length_2d(array, num);
            
            for (var i = 0; i < _len; i++)
            {
                if (array[0][i] == argument[0])
                {
                    if (argument[2])
                        value = string_to_real(array[num][i]);
                    else
                        value = array[num][i];
                    
                    break;
                }
            }
        }
    }
    
    return value;
}

function scr_consum_get_value_for_hover(arg0 = "")
{
    name = scr_consum_get_name(arg0);
    mid_text = ds_map_find_value_ext(global.consum_mid, arg0, "");
    desc = ds_map_find_value_ext(global.consum_desc, arg0, "N/A");
    var _data = ds_map_find_value(global.consum_stat_data, arg0);
    
    if (!__is_undefined(_data))
    {
        var _type = ds_map_find_value(_data, "Cat");
        type = ds_map_find_value_ext(global.consum_type, _type, _type);
        Tier = ds_map_find_value_ext(global.consum_type, ds_map_find_value(_data, "tier"), 0);
        scr_consum_set_attribute("Hunger", ds_map_find_value(_data, "Hunger"));
        scr_consum_set_attribute("Hunger_Change", ds_map_find_value(_data, "Hunger_Change"));
        scr_consum_set_attribute("Hunger_Resistance", ds_map_find_value(_data, "Hunger_Resistance"));
        scr_consum_set_attribute("Thirsty", ds_map_find_value(_data, "Thirsty"));
        scr_consum_set_attribute("Thirst_Change", ds_map_find_value(_data, "Thirst_Change"));
        scr_consum_set_attribute("Intoxication", ds_map_find_value(_data, "Intoxication"));
        scr_consum_set_attribute("Toxicity_Change", ds_map_find_value(_data, "Toxicity_Change"));
        scr_consum_set_attribute("Toxicity_Resistance", ds_map_find_value(_data, "Toxicity_Resistance"));
        scr_consum_set_attribute("Pain", ds_map_find_value(_data, "Pain"));
        scr_consum_set_attribute("Pain_Resistance", ds_map_find_value(_data, "Pain_Resistance"));
        scr_consum_set_attribute("Pain_Change", ds_map_find_value(_data, "Pain_Change"));
        scr_consum_set_attribute("Pain_Limit", ds_map_find_value(_data, "Pain_Limit"));
        scr_consum_set_attribute("Sanity", ds_map_find_value(_data, "Sanity"));
        scr_consum_set_attribute("Sanity_Change", ds_map_find_value(_data, "Sanity_Change"));
        scr_consum_set_attribute("Morale", ds_map_find_value(_data, "Morale"));
        scr_consum_set_attribute("Morale_Change", ds_map_find_value(_data, "Morale_Change"));
        scr_consum_set_attribute("max_mp_res", ds_map_find_value(_data, "max_mp_res"));
        scr_consum_set_attribute("MP_Restoration", ds_map_find_value(_data, "MP_Restoration"));
        scr_consum_set_attribute("max_hp_res", ds_map_find_value(_data, "max_hp_res"));
        scr_consum_set_attribute("Health_Restoration", ds_map_find_value(_data, "Health_Restoration"));
        scr_consum_set_attribute("Healing_Received", ds_map_find_value(_data, "Healing_Received"));
        scr_consum_set_attribute("Condition", ds_map_find_value(_data, "Condition"));
        scr_consum_set_attribute("Immunity", ds_map_find_value(_data, "Immunity"));
        scr_consum_set_attribute("Physical_Resistance", ds_map_find_value(_data, "Physical_Resistance"));
        scr_consum_set_attribute("Nature_Resistance", ds_map_find_value(_data, "Nature_Resistance"));
        scr_consum_set_attribute("Magic_Resistance", ds_map_find_value(_data, "Magic_Resistance"));
        scr_consum_set_attribute("Slashing_Resistance", ds_map_find_value(_data, "Slashing_Resistance"));
        scr_consum_set_attribute("Piercing_Resistance", ds_map_find_value(_data, "Piercing_Resistance"));
        scr_consum_set_attribute("Blunt_Resistance", ds_map_find_value(_data, "Blunt_Resistance"));
        scr_consum_set_attribute("Rending_Resistance", ds_map_find_value(_data, "Rending_Resistance"));
        scr_consum_set_attribute("Fire_Resistance", ds_map_find_value(_data, "Fire_Resistance"));
        scr_consum_set_attribute("Shock_Resistance", ds_map_find_value(_data, "Shock_Resistance"));
        scr_consum_set_attribute("Poison_Resistance", ds_map_find_value(_data, "Poison_Resistance"));
        scr_consum_set_attribute("Caustic_Resistance", ds_map_find_value(_data, "Caustic_Resistance"));
        scr_consum_set_attribute("Frost_Resistance", ds_map_find_value(_data, "Frost_Resistance"));
        scr_consum_set_attribute("Arcane_Resistance", ds_map_find_value(_data, "Arcane_Resistance"));
        scr_consum_set_attribute("Unholy_Resistance", ds_map_find_value(_data, "Unholy_Resistance"));
        scr_consum_set_attribute("Sacred_Resistance", ds_map_find_value(_data, "Sacred_Resistance"));
        scr_consum_set_attribute("Psionic_Resistance", ds_map_find_value(_data, "Psionic_Resistance"));
        scr_consum_set_attribute("Bleeding_Resistance", ds_map_find_value(_data, "Bleeding_Resistance"));
        scr_consum_set_attribute("Fatigue_Change", ds_map_find_value(_data, "Fatigue_Change"));
        scr_consum_set_attribute("Fatigue", ds_map_find_value(_data, "Fatigue"));
        scr_consum_set_attribute("Fatigue_Gain", ds_map_find_value(_data, "Fatigue_Gain"));
        scr_consum_set_attribute("Cooldown_Reduction", ds_map_find_value(_data, "Cooldown_Reduction"));
        scr_consum_set_attribute("VSN", ds_map_find_value(_data, "VSN"));
        scr_consum_set_attribute("Knockback_Resistance", ds_map_find_value(_data, "Knockback_Resistance"));
        scr_consum_set_attribute("Stun_Resistance", ds_map_find_value(_data, "Stun_Resistance"));
        scr_consum_set_attribute("Bleeding_Resistance", ds_map_find_value(_data, "Bleeding_Resistance"));
        scr_consum_set_attribute("Received_XP", ds_map_find_value(_data, "Received_XP"));
        scr_consum_set_attribute("Immunity_Change", ds_map_find_value(_data, "Immunity_Change"));
        scr_consum_set_attribute("Weapon_Damage", ds_map_find_value(_data, "Weapon_Damage"));
        scr_consum_set_attribute("Hit_Chance", ds_map_find_value(_data, "Hit_Chance"));
        scr_consum_set_attribute("FMB", ds_map_find_value(_data, "FMB"));
        scr_consum_set_attribute("CRTD", ds_map_find_value(_data, "CRTD"));
        scr_consum_set_attribute("max_mp", ds_map_find_value(_data, "max_mp"));
        scr_consum_set_attribute("max_hp", ds_map_find_value(_data, "max_hp"));
        scr_consum_set_attribute("Fortitude", ds_map_find_value(_data, "Fortitude"));
        scr_consum_set_attribute("Nausea_Chance", ds_map_find_value(_data, "Nausea_Chance"));
        scr_consum_set_attribute("Poisoning_Chance", ds_map_find_value(_data, "Poisoning_Chance"));
        scr_consum_set_attribute("MP_turn", ds_map_find_value(_data, "MP_turn"));
        scr_consum_set_attribute("HP_turn", ds_map_find_value(_data, "HP_turn"));
        scr_consum_set_attribute("Magic_Power", ds_map_find_value(_data, "Magic_Power"));
        scr_consum_set_attribute("Poisoning_Duration", ds_map_find_value(_data, "Poisoning_Duration"));
        scr_consum_set_attribute("SanitySituational", ds_map_find_value(_data, "SanitySituational"));
        scr_consum_set_attribute("MoraleSituational", ds_map_find_value(_data, "MoraleSituational"));
        var _morale = ds_map_find_value(_data, "MoraleDiet");
        
        if (!__is_undefined(_morale))
        {
            var _diet_key = "o_inv_" + string(arg0);
            var _diet_penalty = scr_psy_diet_penalty_get(_diet_key);
            scr_consum_set_attribute("MoraleDiet", _morale + _diet_penalty);
        }
        
        scr_consum_set_attribute("MoraleTemporary", ds_map_find_value(_data, "MoraleTemporary"));
    }
}

function scr_consum_set_attribute(arg0, arg1)
{
    if (arg1 != 0 && !__is_undefined(arg1))
        ds_map_replace(attributes_data, arg0, arg1);
}

function scr_consum_get_attribute_from_tables(arg0, arg1)
{
    var _data = ds_map_find_value(global.consum_stat_data, arg0);
    
    if (!__is_undefined(_data))
        return ds_map_find_value_ext(_data, arg1, 0);
    
    return 0;
}

function scr_consum_get_name(arg0)
{
    var _name = ds_map_find_value(global.consum_name, arg0);
    
    if (__is_undefined(_name))
    {
        _name = ds_map_find_value(global.book_name, arg0);
        
        if (__is_undefined(_name))
            _name = arg0;
    }
    
    return _name;
}
