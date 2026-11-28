time = scr_timeDayNormalized();

if (time > 0.25 && time < 0.8)
    image_alpha = 0;
else if (time > 0.2 && time < 0.25)
    image_alpha = lerp(image_alpha, 0, 0.01);
else if (time > 0.8 && time < 0.85)
    image_alpha = lerp(image_alpha, 1, 0.01);
else if (time > 0.85 || time < 0.25)
    image_alpha = 1;

with (light)
{
    if (other.image_alpha > 0.5)
    {
        alpha = 0.6 * other.image_alpha;
        lumalpha = 0.6 * other.image_alpha;
    }
    else
    {
        alpha = 0;
        lumalpha = 0;
    }
    
    light_scale_x = 1.3;
    light_scale_y = 1.3;
}

draw_self();
