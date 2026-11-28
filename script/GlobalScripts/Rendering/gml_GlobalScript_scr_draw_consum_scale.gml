function scr_draw_consum_scale()
{
    draw_charges = false;
    event_inherited();
    
    if (!select && !empty && is_drawning)
    {
        var _scale_x = sprite_width - 2;
        var _scale_y = 2;
        var _x = x + 1;
        var _y = (y + sprite_height) - 4;
        var _white_mult = (sec_charge >= charge) ? (sec_charge / max_charge) : (charge / max_charge);
        var _bar_mult = (sec_charge >= charge) ? (charge / max_charge) : (sec_charge / max_charge);
        draw_sprite_ext(s_point, 0, _x, _y + 1, _scale_x, _scale_y, 0, c_black, image_alpha);
        draw_sprite_ext(s_point, 0, _x, _y, _scale_x, _scale_y, 0, make_color_rgb(89, 86, 83), image_alpha);
        draw_sprite_ext(s_point, 0, _x, _y, _scale_x * _white_mult, _scale_y, 0, c_white, image_alpha);
        draw_sprite_ext(s_point, 0, _x, _y, _scale_x * _bar_mult, _scale_y, 0, bar_color, image_alpha);
        sec_charge = lerp(sec_charge, charge, 0.2);
    }
}
