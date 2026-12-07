event_inherited();

if (alarm[0] < 0)
{
    with (owner)
        image_alpha = lerp(image_alpha, 1, 0.05);
}
