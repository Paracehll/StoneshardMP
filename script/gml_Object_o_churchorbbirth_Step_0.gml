if (image_index > 6)
{
    with (100251)
    {
        image_xscale = lerp(image_xscale, 2, 0.05);
        image_yscale = image_xscale / 1.3;
    }
}

if (image_index > 20)
{
    with (o_churchorb_1)
        target_alpha = 1;
}

if (image_index >= 14)
{
    with (o_vampire_archont)
        event_user(1);
}
