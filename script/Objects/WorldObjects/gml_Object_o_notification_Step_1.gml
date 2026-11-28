if (!visible)
{
    if (!instance_exists(o_black_overlay))
    {
        alarm[0] = delay;
        guiVisibility = true;
        scr_guiVisibleUpdate(id, true);
    }
    
    if (alarm[0] == -1)
        exit;
}

if (alarm[0] > 0)
{
    image_alpha = scr_approach(image_alpha, 1, 0.1);
}
else
{
    image_alpha = scr_approach(image_alpha, 0, 0.1);
    
    if (image_alpha == 0)
        instance_destroy();
}
