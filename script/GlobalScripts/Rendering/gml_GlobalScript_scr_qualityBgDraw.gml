function scr_qualityBgDraw(arg0, arg1, arg2)
{
    var _idName_bp = ds_map_find_value_ext(data, "idName", "");
    var _bp_gold_background = _idName_bp == "BountyMoneybag" || _idName_bp == "bounty_basket" || ds_map_find_value_ext(data, "bounty_equipment", false);
    
    if (_bp_gold_background && arg2 != -4)
    {
        var _bp_bg = make_color_rgb(74, 59, 29);
        var _bp_tint = make_color_rgb(143, 110, 43);
        draw_sprite_ext(s_point, 0, arg0, arg1, sprite_get_width(arg2), sprite_get_height(arg2), 0, _bp_bg, 1);
        draw_sprite_ext(arg2, 0, arg0, arg1, 1, 1, 0, _bp_tint, 0.3);
        exit;
    }
    
    var _quality = ds_map_find_value(data, "quality");
    
    if (arg2 != -4 && !__is_undefined(_quality))
    {
        var _colorBG = -4;
        var _colorTexture = -4;
        
        if (!equipped && _quality == UnknownEnum.Value_5 && !ds_map_find_value(data, "identified"))
        {
            if (__is_undefined(ds_map_find_value(data, "cursedQuality")))
                ds_map_set(data, "cursedQuality", choose(UnknownEnum.Value_2, UnknownEnum.Value_3));
            
            _quality = ds_map_find_value(data, "cursedQuality");
        }
        
        switch (_quality)
        {
            case UnknownEnum.Value_2:
                _colorBG = make_color_rgb(32, 36, 42);
                _colorTexture = make_color_rgb(35, 45, 43);
                break;
            
            case UnknownEnum.Value_3:
                _colorBG = make_color_rgb(30, 31, 46);
                _colorTexture = make_color_rgb(34, 39, 56);
                break;
            
            case UnknownEnum.Value_5:
                _colorBG = make_color_rgb(31, 27, 40);
                _colorTexture = make_color_rgb(42, 32, 45);
                break;
            
            case UnknownEnum.Value_6:
                _colorBG = make_color_rgb(33, 31, 45);
                _colorTexture = make_color_rgb(41, 36, 54);
                break;
            
            case UnknownEnum.Value_7:
                _colorBG = make_color_rgb(41, 39, 39);
                _colorTexture = make_color_rgb(34, 32, 35);
                break;
        }
        
        if (_colorBG != -4)
            draw_sprite_ext(s_point, 0, arg0, arg1, sprite_get_width(arg2), sprite_get_height(arg2), 0, _colorBG, 1);
        
        if (_colorTexture != -4)
            draw_sprite_ext(arg2, 0, arg0, arg1, 1, 1, 0, _colorTexture, 1);
    }
}

enum UnknownEnum
{
    Value_2 = 2,
    Value_3,
    Value_5 = 5,
    Value_6,
    Value_7
}
