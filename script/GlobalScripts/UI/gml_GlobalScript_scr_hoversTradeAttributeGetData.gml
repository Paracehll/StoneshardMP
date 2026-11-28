function scr_hoversTradeAttributeGetData(arg0, arg1, arg2)
{
    var _attributeDataArray = -1;
    
    with (arg0)
    {
        var _attributeKey = arg1 + "_" + arg2;
        
        switch (arg2)
        {
            case "SP_Mod_Base":
                var _attributeValue = variable_instance_get_ext(arg0, arg1, 0);
                var _attributeFinalValue = scr_hoversGetAttributeValue(arg1, _attributeValue);
                _attributeDataArray = [_attributeFinalValue, scr_hoversGetAttributeName(arg1, global.attribute_trade_hover), scr_hoversGetAttributeString(arg1, _attributeFinalValue, false, false) + "x", 16777215];
                break;
            
            case "BP_Mod_Base":
                var _attributeValue = variable_instance_get_ext(arg0, arg1, 0);
                var _attributeFinalValue = scr_hoversGetAttributeValue(arg1, _attributeValue) - 100;
                _attributeDataArray = [_attributeFinalValue, scr_hoversGetAttributeName(arg1, global.attribute_trade_hover), scr_hoversGetAttributeString(arg1, _attributeFinalValue), scr_hoversGetAttributeColor(arg1, _attributeFinalValue, make_colour_rgb(114, 222, 142), make_colour_rgb(158, 27, 49), 16777215)];
                break;
            
            case "Fluctuation":
            case "Favorability":
            case "SP_Mod":
                var _attributeValue = variable_instance_get_ext(arg0, _attributeKey, 0);
                var _attributeSupplyKey = arg1 + "_Supply";
                var _attributeSupplyValue = variable_instance_get_ext(arg0, _attributeSupplyKey, 0);
                var _attributeFinalValue = scr_hoversGetAttributeValue(_attributeKey, _attributeValue + _attributeSupplyValue);
                _attributeDataArray = [_attributeFinalValue, scr_hoversGetAttributeName(_attributeKey, global.attribute_trade_hover), scr_hoversGetAttributeString(_attributeKey, _attributeFinalValue), scr_hoversGetAttributeColor(_attributeKey, _attributeFinalValue, make_colour_rgb(114, 222, 142), make_colour_rgb(158, 27, 49), 16777215)];
                break;
            
            case "BP_Mod":
                var _attributeValue = variable_instance_get_ext(arg0, _attributeKey, 0);
                var _attributeFinalValue = scr_hoversGetAttributeValue(_attributeKey, _attributeValue);
                _attributeDataArray = [_attributeFinalValue, scr_hoversGetAttributeName(_attributeKey, global.attribute_trade_hover), scr_hoversGetAttributeString(_attributeKey, _attributeFinalValue, true, true), scr_hoversGetAttributeColor(_attributeKey, _attributeFinalValue, make_colour_rgb(114, 222, 142), make_colour_rgb(158, 27, 49), 16777215)];
                break;
            
            case "BP":
                var _attributeModifierKey = _attributeKey + "_Mod";
                var _attributeDemandKey = arg1 + "_Demand";
                var _attributeFinalKey = _attributeKey + "_Final";
                var _attributeFinalModifierKey = _attributeKey + "_Mod_Final";
                var _attributeValue = variable_instance_get_ext(arg0, _attributeKey, 0);
                var _attributeModifierValue = variable_instance_get_ext(arg0, _attributeModifierKey, 0);
                var _attributeDemandValue = variable_instance_get_ext(arg0, _attributeDemandKey, 0);
                var _attributeFinalValue = scr_hoversGetAttributeValue(_attributeFinalKey, _attributeValue * (1 + _attributeModifierValue + _attributeDemandValue));
                var _attributeFinalModifierValue = scr_hoversGetAttributeValue(_attributeFinalModifierKey, _attributeModifierValue + _attributeDemandValue);
                var _attributeFinalString = scr_hoversGetAttributeString(_attributeFinalKey, _attributeFinalValue, false, false);
                var _attributeFinalModifierString = scr_hoversGetAttributeString(_attributeFinalModifierKey, _attributeFinalModifierValue);
                
                if (_attributeFinalModifierValue != 0)
                    _attributeDataArray = [_attributeFinalValue, scr_hoversGetAttributeName(_attributeKey, global.attribute_trade_hover), "~w~" + _attributeFinalString + "x" + scr_actionsLogGetSpace() + "(~/~" + _attributeFinalModifierString + "~w~)~/~", scr_hoversGetAttributeColor(_attributeFinalModifierKey, _attributeFinalModifierValue, make_colour_rgb(114, 222, 142), make_colour_rgb(158, 27, 49), 16777215)];
                else
                    _attributeDataArray = [_attributeFinalValue, scr_hoversGetAttributeName(_attributeKey, global.attribute_trade_hover), _attributeFinalString + "x", 16777215];
                
                break;
        }
    }
    
    return _attributeDataArray;
}
