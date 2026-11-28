function scr_itemCharSpritesInit()
{
    if (variable_global_exists("__smh_scr_itemCharSpritesInit"))
    {
        if (global.__smh_scr_itemCharSpritesInit)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_itemCharSpritesInit", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (char_sprite == -4)
        char_sprite = scr_item_get_asset(idName, "char_sprite");
    
    if (char_upper_sprite == -4)
        char_upper_sprite = scr_item_get_asset(idName, "char_upper_sprite");
    
    if (slot == "Head")
    {
        char_sprite = sprite_get_index(sprite_get_name(char_sprite) + "_" + scr_atr("nameKey"), char_sprite);
    }
    else if (scr_atr("sexKey") == "Female")
    {
        char_sprite = sprite_get_index(sprite_get_name(char_sprite) + "_female", char_sprite);
        char_upper_sprite = sprite_get_index(sprite_get_name(char_upper_sprite) + "_female", char_upper_sprite);
    }
    
    var _body_sprite = __asset_get_index(scr_atr("BodySprite"));
    var _body_sprite_offset_x = sprite_get_xoffset(_body_sprite);
    var _body_sprite_offset_y = sprite_get_yoffset(_body_sprite);
    
    if (char_sprite != -4)
    {
        var _char_sprite_anchor_array = ds_map_find_value(global.customizationAnchors, char_sprite);
        var _char_sprite_offset_x = 0;
        var _char_sprite_offset_y = 0;
        
        if (__is_undefined(_char_sprite_anchor_array))
        {
            _char_sprite_offset_x = _body_sprite_offset_x;
            _char_sprite_offset_y = _body_sprite_offset_y;
        }
        else
        {
            _char_sprite_offset_x = _char_sprite_anchor_array[0];
            _char_sprite_offset_y = _char_sprite_anchor_array[1];
        }
        
        char_sprite_mask = sprite_get_index(sprite_get_name(char_sprite) + "_mask", -4);
        sprite_set_offset(char_sprite, _char_sprite_offset_x, _char_sprite_offset_y);
        
        if (char_sprite_mask != -4)
            sprite_set_offset(char_sprite_mask, _char_sprite_offset_x, _char_sprite_offset_y);
    }
    
    if (char_upper_sprite != -4)
    {
        var _char_sprite_upper_anchor_array = ds_map_find_value(global.customizationAnchors, char_upper_sprite);
        var _char_sprite_upper_offset_x = 0;
        var _char_sprite_upper_offset_y = 0;
        
        if (__is_undefined(_char_sprite_upper_anchor_array))
        {
            _char_sprite_upper_offset_x = _body_sprite_offset_x;
            _char_sprite_upper_offset_y = _body_sprite_offset_y;
        }
        else
        {
            _char_sprite_upper_offset_x = _char_sprite_upper_anchor_array[0];
            _char_sprite_upper_offset_y = _char_sprite_upper_anchor_array[1];
        }
        
        char_upper_sprite_mask = sprite_get_index(sprite_get_name(char_upper_sprite) + "_mask", -4);
        sprite_set_offset(char_upper_sprite, _char_sprite_upper_offset_x, _char_sprite_upper_offset_y);
        
        if (char_upper_sprite_mask != -4)
            sprite_set_offset(char_upper_sprite_mask, _char_sprite_upper_offset_x, _char_sprite_upper_offset_y);
    }
}
