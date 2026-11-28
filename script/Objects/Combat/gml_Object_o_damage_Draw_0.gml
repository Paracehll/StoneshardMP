draw_set_font(global.f_digits);
draw_set_halign(fa_center);
var koef = 1 - image_xscale;
var outline = 1;
var ydiff = scale + (crit_effect * 0.1);
var angle = 0;

if (crit_effect)
{
    if (global.GFX)
    {
        shader_set(sh_whiteblend);
        
        if (diss > 0)
            shader_set_uniform_f(white_col, diss);
        else
            shader_set_uniform_f(white_col, 0);
    }
    
    var size = 0.2 * image_alpha * sin(current_time / 70);
    draw_sprite_ext(s_crit, frame, x, y + 8, 1.3 + size, 1 / (1 + size), 0, image_blend, (image_xscale * image_alpha) + 0.01);
    diss /= 1.25;
}

draw_text_transformed_colour(x + outline, (y - 4) + outline, damage, ydiff / 2, ydiff / 2, angle, c_black, c_black, c_black, c_black, 0.1 + image_alpha);
draw_text_transformed_colour(x, y - 4, damage, ydiff / 2, ydiff / 2, angle, col_dmg, col_dmg, col_dmg, col_dmg, 0.1 + image_alpha);
draw_set_halign(fa_left);
draw_set_font(global.f_dmg);
shader_reset();
