var lhand = scr_is_weapon_type("sword");
var rhand = scr_is_right_hand_type("sword");
__dsDebuggerMapClear(data);

if (lhand || rhand)
{
    var _durability_ration = 0;
    
    with (o_inv_right_hand)
    {
        with (children)
        {
            if (type == "sword")
                _durability_ration = scr_inv_atr("Duration") / scr_inv_atr("MaxDuration");
        }
    }
    
    if (_durability_ration)
    {
        if (_durability_ration > 0.8)
            ds_map_add(data, "Bleeding_Chance_Main", 7);
        
        if (_durability_ration > 0.9)
            ds_map_add(data, "Weapon_Damage_Main", 5);
        
        if (_durability_ration > 0.95)
            ds_map_add(data, "CRT_Main", 3);
    }
    
    _durability_ration = 0;
    
    with (o_inv_left_hand)
    {
        with (children)
        {
            if (type == "sword")
                _durability_ration = scr_inv_atr("Duration") / scr_inv_atr("MaxDuration");
        }
    }
    
    if (_durability_ration)
    {
        if (_durability_ration > 0.8)
            ds_map_add(data, "Bleeding_Chance_Off", 7);
        
        if (_durability_ration > 0.9)
            ds_map_add(data, "Weapon_Damage_Off", 5);
        
        if (_durability_ration > 0.95)
            ds_map_add(data, "CRT_Off", 3);
    }
}

event_inherited();
