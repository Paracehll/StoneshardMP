if (sprite_exists(sprite_index))
{
    var _alpha = (alpha - dalph) / 1.4;
    
    if (_alpha > 0)
    {
        __gpu_set_blendmode(1);
        draw_sprite_ext(lightSprite, lumFrame, x + xshift, y + y_shift, image_xscale * light_scale_x, image_yscale * light_scale_y, image_angle, blend, _alpha);
        __gpu_set_blendmode(0);
    }
}
