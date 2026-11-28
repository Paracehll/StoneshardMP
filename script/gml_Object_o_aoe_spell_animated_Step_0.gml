event_inherited();
depth = -y - 30;
image_angle = direction;
image_xscale = lerp(image_xscale, 1, 0.2);

if (instance_exists(owner))
{
    if (!is_visible(owner))
    {
        image_speed = 100;
        aoe_alarm_delay = 1;
    }
}

if (!is_execute)
{
    if (image_index >= (cast_frame + 0.5))
    {
        is_execute = true;
        event_user(3);
    }
}
