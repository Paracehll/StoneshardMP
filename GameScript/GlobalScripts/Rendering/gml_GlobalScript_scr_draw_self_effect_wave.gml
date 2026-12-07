function scr_draw_self_effect_wave()
{
    if (waterDrawState != 2 && isGround != 1)
    {
        var _waterwaveX = draw_x;
        var _waterwaveY = draw_y;
        
        if (isGround == 0)
        {
            _waterwaveX += (waterwaveShallowOffset[0] * sign(image_xscale));
            _waterwaveY += waterwaveShallowOffset[1];
        }
        else
        {
            _waterwaveX += (waterwaveDeepOffset[0] * sign(image_xscale));
            _waterwaveY += waterwaveDeepOffset[1];
        }
        
        draw_sprite_ext(waterwave, current_time / 100, _waterwaveX, _waterwaveY, sign(image_xscale), 1, 0, c_white, 1);
    }
}
