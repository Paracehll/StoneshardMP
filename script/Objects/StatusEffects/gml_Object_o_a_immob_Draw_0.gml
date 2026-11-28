if (targetVisible)
{
    with (target)
    {
        var _scale = 170;
        
        if (global.GFX)
        {
            shader_set(sh_whiteblend);
            shader_set_uniform_f(white_col, diss);
        }
        
        draw_sprite_ext(other.sprite_index, other.image_index, x, y, 1 + (other.target_diss / _scale), 1 + (other.target_diss / _scale), 0, c_white, 1);
        
        if (global.GFX)
            shader_reset();
    }
}

target_diss /= 1.25;
