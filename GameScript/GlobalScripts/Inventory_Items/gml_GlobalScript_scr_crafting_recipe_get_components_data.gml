function scr_crafting_recipe_get_components_data(arg0)
{
    var _recipeDataMap = scr_crafting_recipe_get_map(arg0);
    var _array = [];
    
    for (var _i = 1; _i <= 6; _i++)
    {
        var _componentKey = "Recipe" + string(_i);
        var _componentValue = ds_map_find_value(_recipeDataMap, _componentKey);
        
        if (_componentValue != "-" && !__is_undefined(_componentValue))
            array_push(_array, _componentValue, "N/A", true);
    }
    
    var _additivesValue = ds_map_find_value(_recipeDataMap, "ADDITIVES");
    
    if (!__is_undefined(_additivesValue) && _additivesValue != "X")
    {
        if (_additivesValue == "V")
            array_push(_array, "additive", "N/A", false);
        else
            array_push(_array, _additivesValue, "N/A", false);
    }
    
    var _arrayLength = array_length(_array);
    
    for (var _i = 0; _i < _arrayLength; _i += 3)
    {
        var _componentPartsArray = string_split_custom(_array[_i], ",");
        var _componentPartsArrayLength = array_length(_componentPartsArray);
        var _componentText = "";
        
        for (var _j = 0; _j < _componentPartsArrayLength; _j++)
        {
            var _componentKey = string_trim(_componentPartsArray[_j]);
            var _componentName = ds_map_find_value_ext(global.consum_name, _componentKey);
            
            if (__is_undefined(_componentName))
                _componentName = ds_map_find_value_ext(global.consum_type, _componentKey);
            
            if (__is_undefined(_componentName))
                _componentName = ds_map_find_value_ext(global.weapon_name, _componentKey, _componentKey);
            
            _componentText += scr_stringTransformFirst(_componentName, true);
            
            if ((_j + 1) != _componentPartsArrayLength)
                _componentText += " / ";
        }
        
        _array[_i + 1] = _componentText;
    }
    
    return _array;
}
