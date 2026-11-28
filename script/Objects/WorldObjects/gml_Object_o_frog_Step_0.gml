event_inherited();

if (alarm[0] == -1 && percent != 100)
{
    percent = scr_approach(percent, 100, spd);
    percentNormalized = percent / 100;
    offset = sin(pi * percentNormalized) * height;
    x = lerp(startX, endX, percentNormalized);
    y = lerp(startY, endY, percentNormalized) - offset;
    image_index = scr_convertToNewRange(percent, 0, image_number - 1, 0, 100);
    
    if (percent == 100)
    {
        if (!scr_is_ground(x, y))
        {
            instance_create_depth(x, y, 0, o_water_bilp);
            instance_destroy();
            exit;
        }
        
        alarm[0] = irandom_range(delayMin, delayMax);
    }
}

depth = (-y + 10) - offset;
