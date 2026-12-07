if (alarm[0] == -1)
{
    scr_drawText(x, y, name, is_activate ? 16777215 : make_colour_rgb(74, 72, 86));
    
    if (enter && is_activate)
        draw_sprite_ext(sprite_index, 0, x, y, image_xscale, 1, 0, c_white, 0.1);
}
