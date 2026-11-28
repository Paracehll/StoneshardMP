function scr_spriteTransformInit()
{
    stX = x;
    stY = y;
    stScaleX = image_xscale;
    stScaleY = image_yscale;
    is_life = false;
    is_life_anim = false;
    is_flying = false;
    is_flying_anim = false;
    flying_amplitude = 3;
    flying_height = 10;
    diff_x = x;
    diff_y = y;
    diss = 0;
    ediss = 0;
    draw_x = x;
    draw_y = y;
    drawdir = 0;
}
