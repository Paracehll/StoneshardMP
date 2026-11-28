event_inherited();

if (!select && !empty && is_drawning)
{
    if (draw_charges && !equipped)
    {
        for (var _i = 1; _i <= charge; _i++)
        {
            draw_sprite_ext(s_dust, 0, (x + 1 + (_i * 3)) - 2, (y + sprite_height) - 3, 2, 2, 0, c_black, image_alpha);
            draw_sprite_ext(s_dust, 0, (x + (_i * 3)) - 2, (y + sprite_height) - 4, 2, 2, 0, c_white, image_alpha);
        }
    }
    
    if (can_stack)
        scr_drawText(x + 1, y + sprite_height + 1, stack, 16777215, 0, 2);
}
