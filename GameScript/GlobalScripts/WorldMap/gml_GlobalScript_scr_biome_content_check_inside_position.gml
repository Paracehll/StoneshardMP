function scr_biome_content_check_inside_position(arg0 = 2)
{
    if (sprite_exists(sprite_index))
    {
        var _xBorderMin = arg0;
        var _xBorderMax = (room_width / 26) - arg0;
        var _yBorderMin = arg0;
        var _yBorderMax = (room_height / 26) - arg0;
        var _x = round(((x + sprite_width) - sprite_xoffset) / 26);
        var _y = round(((y + sprite_height) - sprite_yoffset) / 26);
        
        if (_xBorderMin > _x || _xBorderMax < _x || _yBorderMin > _y || _yBorderMax < _y)
            return false;
        else
            return true;
    }
    else
    {
        __show_debug_message("SpriteNotExists");
        return true;
    }
}
