if (global.UI_is_on)
{
    if (x != xprevious || y != yprevious)
        image_index = scr_autotiling();
    
    draw_self();
}
