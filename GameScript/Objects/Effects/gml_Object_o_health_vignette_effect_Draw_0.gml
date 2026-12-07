if (room != r_GlobalMap && instance_exists(oCamera))
{
    var _maxAlpha = 0;
    
    if (HP <= 0.4 || debuffsExist)
        _maxAlpha = max(1 - (HP / 0.4), debuffsExist);
    
    if (alpha != 0)
    {
        var _scaleX = global.cameraWidth / sprite_width;
        var _scaleY = global.cameraHeight / sprite_height;
        draw_sprite_ext(sprite_index, 0, global.cameraX, global.cameraY, _scaleX, _scaleY, 0, c_white, alpha);
        
        if (comaExists)
            draw_sprite_ext(s_point, 0, global.cameraX, global.cameraY, global.cameraWidth, global.cameraHeight, 0, make_color_rgb(6, 0, 16), alpha);
    }
    
    alpha = scr_approach(alpha, _maxAlpha, 0.1);
    
    if (snd != -4)
    {
        var _level = min(_maxAlpha * 1.5, 1);
        audio_sound_gain(snd, _level, 0);
    }
}
