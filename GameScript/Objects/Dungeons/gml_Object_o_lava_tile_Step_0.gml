event_inherited();
lavabg.image_index = image_index;

if (scr_chance_value(1))
{
    with (instance_create_depth(x + irandom_range(-3, 3), y, 0, o_firemagick_paricle))
    {
        speed = 3 + random(3);
        direction = random_range(180, 0);
    }
}
