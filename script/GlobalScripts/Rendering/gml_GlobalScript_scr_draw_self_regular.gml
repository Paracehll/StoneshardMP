function scr_draw_self_regular()
{
    if (isGround == 0)
        scr_drawSpritePart(sprite_index, image_index, stX, stY, stScaleX, stScaleY, image_angle, image_blend, image_alpha, drawSpriteLeft, drawSpriteTop, drawSpriteRight, drawSpriteBottom);
    else
        draw_sprite_ext(sprite_index, image_index, stX, stY, stScaleX, stScaleY, image_angle, image_blend, image_alpha);
}
