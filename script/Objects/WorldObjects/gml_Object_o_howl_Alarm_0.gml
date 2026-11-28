with (owner)
{
    with (scr_guiAnimation_ext(x, y, 1901, 1, 1, 0))
    {
        scr_set_lt();
        x_shift = -3;
        y_shift = -10;
    }
}

alarm[11] = is_fast_animation ? 1 : 10;
