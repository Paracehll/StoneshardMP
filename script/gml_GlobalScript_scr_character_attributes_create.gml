function scr_character_attributes_create(arg0, arg1, arg2, arg3, arg4 = true, arg5 = -4)
{
    var _attributesKeysArray = ["STR", "AGL", "PRC", "Vitality", "WIL"];
    var _attributesKeysArrayLength = array_length(_attributesKeysArray);
    
    for (var _i = 0; _i < _attributesKeysArrayLength; _i++)
    {
        var _attributeID = scr_guiCreateInteractive(id, 5872, arg3, arg0, arg1 + (_i * 17));
        var _attributeKey = _attributesKeysArray[_i];
        var _attributeName = ds_map_find_value(global.attribute, _attributeKey);
        var _attributeDescription = ds_map_find_value(global.attribute_desc, _attributeKey);
        
        with (_attributeID)
        {
            attributeKey = _attributeKey;
            attributeName = _attributeName;
            attributeDescription = _attributeDescription;
            depth = arg3;
            image_xscale = arg2;
            textAreaWidth = image_xscale;
            updateValue = arg4;
            
            if (is_array(arg5))
                attributeValue = arg5[_i];
        }
        
        if (arg4)
        {
            var _attributeButtonID = scr_guiCreateInteractive(id, 5869, depth - 5, (arg0 + arg2) - 9, arg1 + 7 + (_i * 17));
            
            with (_attributeButtonID)
                attributeKey = _attributeKey;
        }
    }
}
