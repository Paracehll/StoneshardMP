if (crit_effect)
{
    image_xscale += crit_effect;
    diss = 250;
    
    if (!scr_isInFog(x, y, false))
        scr_camera_shake(random_range(5, 9));
}

alarm[1] = 5;

if (is_real(damage))
    damage = round(damage);

if (string(damage) == "0")
    instance_destroy();
else
    visible = true;
