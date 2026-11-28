if (spriteBottom)
{
    if (image_alpha < 1)
        draw_sprite_ext(spriteBottom, 0, x, y, image_xscale, image_yscale, image_angle, image_blend, 1 - image_alpha);
    
    if (image_alpha != 0)
    {
        draw_sprite_ext(sprite_index, 1, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
        draw_sprite_ext(sprite_index, 0, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
    }
    
    image_alpha = scr_approach(image_alpha, !(unitMeeting || mouseMeeting), 0.1);
}
else
{
    draw_sprite(sprite_index, 1, x, y);
    draw_sprite(sprite_index, 0, x, y);
}
