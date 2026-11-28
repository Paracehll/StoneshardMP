function scr_unitBlinkUpdate()
{
    if (blink_has && is_life && !isIdleAnimation)
        return (0.52 * sin((current_time / 500) + blink_offset)) > 0.5;
    else
        return image_index;
}
