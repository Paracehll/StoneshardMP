event_inherited();
image_yscale = 1;

if (image_index < 10 && is_bleeding)
{
    repeat (irandom(3))
    {
        with (instance_create_depth(x, y, 0, o_bloodpart))
        {
            direction = 0;
            speed = -(1 + random(13)) * image_xscale;
        }
    }
}
