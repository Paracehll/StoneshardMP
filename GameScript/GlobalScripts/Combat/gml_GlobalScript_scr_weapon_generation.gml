function scr_weapon_generation()
{
    empty = false;
    scr_inventory_weapon_get_params();
    
    if (is_new)
    {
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
        scr_weapon_prefix_generation("Fire_Damage", "Weapon", 2, 1);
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
        
        if (ds_map_find_value(data, "rarity") == "Unique")
            determined_quality = Unique;
        
        if (determined_quality != -4)
        {
            quality = determined_quality;
        }
        else
        {
            quality = Common;
            
            if (scr_chance_value(20, 1))
                quality = Uncommon;
            
            if (scr_chance_value(10, 1))
                quality = Rare;
            
            if (quality == Uncommon || quality == Rare)
            {
                if (scr_chance_value(10))
                    quality = Curse;
            }
        }
        
        var common_chars = 0;
        var rare_chars = 0;
        identified = true;
        key = "";
        var char = 0;
        
        switch (quality)
        {
            case Common:
                identified = true;
                break;
            
            case Uncommon:
                if (scr_chance_value(50))
                    common_chars = 1;
                else
                    rare_chars = 1;
                
                identified = false;
                break;
            
            case Rare:
                repeat (2)
                {
                    if (scr_chance_value(50))
                        common_chars += 1;
                    else
                        rare_chars += 1;
                }
                
                identified = false;
                break;
            
            case Curse:
            case Epic:
                repeat (2)
                {
                    if (scr_chance_value(50))
                        common_chars = 1;
                    else
                        rare_chars = 1;
                }
                
                identified = 0;
                break;
        }
        
        n = 0;
        scr_weapon_generation_prefix_search(common_chars, common);
        scr_weapon_generation_prefix_search(rare_chars, rare);
        
        if (n == 0)
            ds_map_add(data, "key", key);
        
        ds_map_add(data, "Suffix", string(quality) + " " + type);
        ds_map_add(data, "Colour", ds_map_find_value(tech, string(quality)));
        curse_list = __dsDebuggerListCreate();
        ds_map_add(data, "cursedQuality", -4);
        
        if (quality == Curse)
        {
            scr_Curse();
            ds_map_add(data, ds_list_find_value(curse_list, 2), ds_list_find_value(curse_list, 3));
            ds_map_replace(data, "is_cursed", true);
            
            if ((common_chars + rare_chars) == 1)
                ds_map_replace(data, "cursedQuality", Uncommon);
            else
                ds_map_replace(data, "cursedQuality", Rare);
        }
        else
        {
            ds_map_add(data, "is_cursed", false);
        }
        
        ds_map_add_list(data, "Curse", curse_list);
        ds_map_add(data, "identified", identified);
        ds_map_add(data, "quality", quality);
        effect = __dsDebuggerMapDestroy(effect);
        common = __dsDebuggerMapDestroy(common);
        slotmap = __dsDebuggerMapDestroy(slotmap);
        rare = __dsDebuggerMapDestroy(rare);
        tech = __dsDebuggerMapDestroy(tech);
    }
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
