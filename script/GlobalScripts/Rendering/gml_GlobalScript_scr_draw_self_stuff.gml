function scr_draw_self_stuff()
{
    scr_spriteTransformUpdate();
    draw_sprite_ext(sprite_index, image_index, stX, stY, stScaleX, stScaleY, image_angle, image_blend, image_alpha);
}
