if (targetVisible)
{
    with (target)
    {
        var _scale = other.target_diss / 270;
        
        if (global.GFX)
        {
            shader_set(sh_whiteblend);
            shader_set_uniform_f(white_col, diss);
        }
        
        draw_sprite_ext(other.sprite_index, other.image_index, other.x, other.y, 1 + _scale, 1 + _scale, 0, c_white, 1 - _scale);
        
        if (global.GFX)
            shader_reset();
    }
}

target_diss /= 1.25;
