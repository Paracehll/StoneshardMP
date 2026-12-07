function scr_draw_text_ext_transformed_shadow()
{
    var _x = argument[0];
    var _y = argument[1];
    var _string = argument[2];
    var _scaleX = argument[3];
    var _scaleY = argument[4];
    var _angle = argument[5];
    var _color = argument[6];
    var _alpha = 1;
    var _previousAlpha = draw_get_alpha();
    
    if (argument_count > 9)
        _alpha = argument[9];
    
    draw_set_alpha(_alpha);
    draw_set_color(c_black);
    draw_text_ext_transformed(_x + 1, _y + 1, _string, argument[7], argument[8], _scaleX, _scaleY, _angle);
    draw_set_color(_color);
    draw_text_ext_transformed(_x, _y, _string, argument[7], argument[8], _scaleX, _scaleY, _angle);
    draw_set_alpha(_previousAlpha);
    draw_set_color(c_white);
}
