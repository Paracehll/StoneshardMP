event_inherited();

if (is_crit)
{
    scr_modifer_duration_change(1);
    
    with (owner)
        scr_guiAnimation_ext(x, y, 1061, 1, 1);
}
