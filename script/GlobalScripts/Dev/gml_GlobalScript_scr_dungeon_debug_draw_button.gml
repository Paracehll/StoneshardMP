function scr_dungeon_debug_draw_button(arg0, arg1, arg2, arg3 = -4)
{
    var _sprite = 15612;
    var _cornerSize = 7;
    var _subimg = 0;
    var _width = string_width(arg2) + _cornerSize;
    var _height = string_height(arg2);
    var _spriteWidth = sprite_get_width(_sprite);
    var _spriteHeight = sprite_get_height(_sprite);
    var _txtOffset = 1;
    draw_set_color(c_white);
    var _mx = device_mouse_x_to_gui(0);
    var _my = device_mouse_y_to_gui(0);
    var _release = mouse_check_button_released(mb_left);
    var _pointed = point_in_rectangle(_mx, _my, arg0, arg1, arg0 + _width + (_cornerSize * 2), arg1 + _height + (_cornerSize * 2));
    
    if (_pointed)
    {
        _subimg = 2;
        _txtOffset = 2;
        
        if (mouse_check_button(mb_left))
            _subimg = 1;
        
        if (_release && arg3 != -4)
            script_execute(arg3);
    }
    
    draw_sprite_part(_sprite, _subimg, 0, 0, _cornerSize, _cornerSize, arg0, arg1);
    draw_sprite_part_ext(_sprite, _subimg, _cornerSize, 0, 1, _cornerSize, arg0 + _cornerSize, arg1, _width - _cornerSize, 1, c_white, 1);
    draw_sprite_part(_sprite, _subimg, _spriteWidth - _cornerSize, 0, _cornerSize, _cornerSize, arg0 + _width, arg1);
    draw_sprite_part_ext(_sprite, _subimg, 0, _cornerSize, _cornerSize, 1, arg0, arg1 + _cornerSize, 1, _height, c_white, 1);
    draw_sprite_part_ext(_sprite, _subimg, _cornerSize, _cornerSize, 1, 1, arg0 + _cornerSize, arg1 + _cornerSize, _width - _cornerSize, _height, c_white, 1);
    draw_sprite_part_ext(_sprite, _subimg, _spriteWidth - _cornerSize, _cornerSize, _cornerSize, 1, arg0 + _width, arg1 + _cornerSize, 1, _height, c_white, 1);
    draw_sprite_part(_sprite, _subimg, 0, _spriteHeight - _cornerSize, _cornerSize, _cornerSize, arg0, arg1 + _cornerSize + _height);
    draw_sprite_part_ext(_sprite, _subimg, _cornerSize, _spriteHeight - _cornerSize, 1, _cornerSize, arg0 + _cornerSize, arg1 + _cornerSize + _height, _width - _cornerSize, 1, c_white, 1);
    draw_sprite_part(_sprite, _subimg, _spriteWidth - _cornerSize, _spriteHeight - _cornerSize, _cornerSize, _cornerSize, arg0 + _width, arg1 + _cornerSize + _height);
    draw_text(arg0 + _cornerSize, arg1 + _cornerSize + _txtOffset, arg2);
}
