function scr_consum_hilda_enchant_assign(arg0 = object_index)
{
    var _attribute_name = "";
    var _attribute_value = 0;
    
    switch (arg0)
    {
        case 862:
            _attribute_name = "Lifesteal";
            _attribute_value = min(2 + (0.33 * scr_atr("GulonKills", 0)), 7);
            break;
        
        case 839:
            _attribute_name = "Damage_Received";
            _attribute_value = -min(3 + (0.5 * scr_atr("YoungTrollKills", 0)), 10);
            break;
        
        case 5094:
            _attribute_name = "Weapon_Damage";
            _attribute_value = min(3 + (0.5 * scr_atr("BearKills", 0)), 10);
            break;
        
        case 3066:
            _attribute_name = "EVS";
            _attribute_value = min(3 + (0.25 * scr_atr("HarpyKills", 0)), 10);
            break;
        
        case 1620:
            _attribute_name = "Manasteal";
            _attribute_value = min(3 + (0.25 * scr_atr("CrawlerKills", 0)), 7);
            break;
        
        case 5087:
            _attribute_name = "max_hp";
            _attribute_value = min(3 + (0.5 * scr_atr("BisonKills", 0)), 10);
            break;
        
        case 5080:
            _attribute_name = "max_mp";
            _attribute_value = min(2 + (0.2 * scr_atr("DeerSaigaKills", 0)), 10);
            break;
        
        case 5091:
            _attribute_name = "max_mp";
            _attribute_value = min(2 + (0.2 * scr_atr("DeerSaigaKills", 0)), 8);
            break;
        
        case 2874:
            _attribute_name = "Abilities_Energy_Cost";
            _attribute_value = -min(2 + (0.25 * scr_atr("WolfKills", 0)), 8);
            break;
        
        case 2069:
            _attribute_name = "Magic_Power";
            _attribute_value = min(3 + (0.5 * scr_atr("MooseKills", 0)), 15);
            break;
        
        case 4263:
            _attribute_name = "Fatigue_Gain";
            _attribute_value = min(3 + (0.25 * scr_atr("RockeaterKills", 0)), 20);
            break;
        
        case 4159:
            _attribute_name = "Cooldown_Reduction";
            _attribute_value = -min(3 + (0.33 * scr_atr("BoarKills", 0)), 10);
            break;
        
        case 1472:
            _attribute_name = "Health_Restoration";
            _attribute_value = min(3 + (0.2 * scr_atr("GhoulKills", 0)), 10);
            break;
    }
    
    return [_attribute_name, _attribute_value];
}
