draw_self();
left_x = (x - (sprite_width / 2)) + 60;
left_y = (y - (sprite_height / 2)) + 20 + scr_font_shift();
right_x = x + 6;
right_y = (y - (sprite_height / 2)) + 20 + scr_font_shift();
draw_set_font(global.f_digits);
var col = make_colour_rgb(46, 45, 44);

if (pages == 1)
{
    draw_text_ext_transformed_colour(left_x + shift_x, left_y, text[0], line_height, width * 2, 0.5, 0.5, 0, col, col, col, col, 1);
}
else
{
    var _array_size = array_length(image_array);
    var _i = 2 * page_number;
    
    if (_i < _array_size)
    {
        var _spr = image_array[_i];
        
        if (_spr != -4)
            draw_sprite(_spr, 0, left_x, left_y);
    }
    
    _i++;
    
    if (_i < _array_size)
    {
        var _spr = image_array[_i];
        
        if (_spr != -4)
            draw_sprite(_spr, 0, right_x, right_y);
    }
    
    draw_text_ext_transformed_colour(left_x + shift_x, left_y, text[2 * page_number], line_height, width * 2, 0.5, 0.5, 0, col, col, col, col, 1);
    draw_text_ext_transformed_colour(right_x + shift_x, right_y, text[(2 * page_number) + 1], line_height, width * 2, 0.5, 0.5, 0, col, col, col, col, 1);
}

if (pages > 2)
{
    draw_text_transformed_colour(x - 132, y + 103, (2 * page_number) + 1, 0.5, 0.5, 0, col, col, col, col, 1);
    draw_text_transformed_colour(x + 90, y + 103, (2 * page_number) + 2, 0.5, 0.5, 0, col, col, col, col, 1);
}

draw_set_font(global.f_dmg);
