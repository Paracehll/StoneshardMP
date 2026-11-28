function scr_spriteTransformUpdate(arg0 = true)
{
    var d_diss = (diss / 60) + (ediss / 60);
    
    if (arg0 && is_life && is_life_anim)
    {
        var step = 8;
        var sn = 0;
        var yAmplitude = 2;
        var twosn = 0;
        
        if (global.spriteangle)
        {
            sn = sin((current_time / 200) + xstart) / 2;
            twosn = cos((current_time / 100) + xstart + 1.5707963267948966) / 2;
        }
        
        var dist = point_distance(0, 0, diff_x, diff_y);
        
        if (is_flying && is_flying_anim)
        {
            var fly = ((flying_height_current / flying_height) * flying_amplitude * cos((current_time / 200) + xstart)) - flying_height_current;
            stX = draw_x + (3 * lengthdir_x(d_diss, drawdir));
            stY = (draw_y - abs(3 * sin(dist / 10))) + (3 * lengthdir_y(d_diss, drawdir)) + fly;
            flying_height_current = lerp(flying_height_current, flying_height, 0.2);
        }
        else
        {
            stX = draw_x + (3 * lengthdir_x(d_diss, drawdir)) + sn;
            stY = (draw_y + (2 * lengthdir_y(d_diss, drawdir))) - twosn - (yAmplitude * sin(dist / step));
            flying_height_current = lerp(flying_height_current, 0, 0.2);
        }
        
        stScaleX = image_xscale;
        stScaleY = max(((image_yscale - (d_diss * 0.03)) + (0.01 * twosn)) - 0.01, 1);
    }
    else
    {
        stX = draw_x + lengthdir_x(d_diss, drawdir);
        stY = draw_y + lengthdir_y(d_diss, drawdir);
        stScaleX = image_xscale;
        stScaleY = image_yscale;
    }
}
