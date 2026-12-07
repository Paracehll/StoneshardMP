event_inherited();
text_position = "recipe";
icon = 14118;

if (object_is_ancestor(object_index, o_inv_recipes_craft) || object_is_ancestor(object_index, o_loot_recipes_craft))
{
    text_position = "schematic";
    icon = 12091;
}

is_execute = false;
drop_gui_sound = 1129;
pickup_sound = 1130;
delete_after_use = false;
use_text = ds_list_find_value(global.context_menu, 23);
recipes_list_key = "recipesFoodOpened";
scr_consum_atr(1);
idName = string_delete(object_get_name(object_index), 1, 13);
log_text = "learnRecipe";
use_text = ds_list_find_value(global.context_menu, 21);
mid_text = ds_map_find_value_ext(global.consum_mid, text_position, "N/A");
mid_text += "\n\n";

if (object_is_ancestor(object_index, o_inv_recipes))
{
    type = scr_stringTransform(ds_map_find_value(global.consum_name, text_position));
    name = scr_actionsLogGetSymbol("openQuote") + ds_map_find_value(global.consum_name, idName) + scr_actionsLogGetSymbol("closeQuote");
    desc = ds_map_find_value_ext(global.consum_desc, text_position, "N/A");
}
else
{
    name = ds_map_find_value(global.consum_name, text_position);
    ds_map_replace(data, "Name", name);
}

var _data = scr_crafting_recipe_get_map(idName);

if (!__is_undefined(_data))
{
    var _componentsDataArray = scr_crafting_recipe_get_components_data(idName);
    var _componentsDataArrayLength = array_length(_componentsDataArray);
    var _componentsTextRequired = "";
    var _componentsTextOptional = "";
    var _commaEnum = scr_actionsLogGetSymbol("commaEnum");
    var _space = scr_actionsLogGetSpace();
    
    for (var _i = 0; _i < _componentsDataArrayLength; _i += 3)
    {
        var _componentText = _componentsDataArray[_i + 1];
        var _componentRequired = _componentsDataArray[_i + 2];
        
        if (_componentRequired)
        {
            if (_componentsTextRequired != "")
                _componentsTextRequired += "\n";
            
            _componentsTextRequired += ("•" + _componentText);
        }
        else
        {
            if (_componentsTextOptional != "")
                _componentsTextOptional += (_commaEnum + _space);
            
            _componentsTextOptional += ("~bl~" + _componentText + "~/~");
        }
    }
    
    mid_text += _componentsTextRequired;
    
    if (_componentsTextOptional != "")
        mid_text += ("\n\n" + ds_list_find_value(global.inv_text, 70) + scr_actionsLogGetSymbol("colon") + _space + _componentsTextOptional);
}

generate_mid_text = function()
{
    if (ds_map_find_value(data, "charge") == 0)
    {
        if (mid_text != "")
            mid_text += "\n\n";
        
        mid_text += ("~r~" + ds_list_find_value(global.other_hover, 76) + "~/~");
    }
};

title = ds_list_find_value(global.other_hover, 77);
