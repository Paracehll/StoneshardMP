event_inherited();

if (is_data_exist)
{
    with (target)
    {
        __dsDebuggerMapClear(other.data);
        ds_map_add(other.data, "Fortitude", 4 * other.stage);
        ds_map_add(other.data, "Block_Recovery", 4 * other.stage);
        
        if (EVS > PRR)
            ds_map_add(other.data, "EVS", 4 * other.stage);
        else
            ds_map_add(other.data, "PRR", 4 * other.stage);
        
        var _headDef, _bodyDef, _armsDef, _legsDef;
        
        if (is_player())
        {
            _headDef = max(math_round(scr_inv_param_slot("DEF", 4790) * 0.06 * other.stage), 1);
            _bodyDef = max(math_round(scr_inv_param_slot("DEF", 4784) * 0.06 * other.stage), 1);
            _armsDef = max(math_round(scr_inv_param_slot("DEF", 4787) * 0.06 * other.stage), 1);
            _legsDef = max(math_round(scr_inv_param_slot("DEF", 4786) * 0.06 * other.stage), 1);
        }
        else
        {
            var _ArmorDurabilityNormalized = ArmorDurability / 100;
            _headDef = max(math_round(bHead_DEF * _ArmorDurabilityNormalized * 0.06 * other.stage), 1);
            _bodyDef = max(math_round(bBody_DEF * _ArmorDurabilityNormalized * 0.06 * other.stage), 1);
            _armsDef = max(math_round(bArms_DEF * _ArmorDurabilityNormalized * 0.06 * other.stage), 1);
            _legsDef = max(math_round(bLegs_DEF * _ArmorDurabilityNormalized * 0.06 * other.stage), 1);
        }
        
        ds_map_add(other.data, "Head_DEF", _headDef);
        ds_map_add(other.data, "Body_DEF", _bodyDef);
        ds_map_add(other.data, "Arms_DEF", _armsDef);
        ds_map_add(other.data, "Legs_DEF", _legsDef);
    }
}
