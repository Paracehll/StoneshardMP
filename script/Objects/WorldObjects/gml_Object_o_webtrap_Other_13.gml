event_inherited();

with (target)
{
    if (variable_instance_exists(id, "size"))
    {
        if (size != "tiny" && size != "giant")
            scr_effect_create(9611, 2, id);
    }
}

crawler_climbdown();
image_speed = 1;
