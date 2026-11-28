repeat (6 + irandom_range(2, 4))
{
    with (instance_create_depth(x + random_range(-5, 5), y + irandom(13), depth - 1, o_waterpart))
    {
        speed = 4 + random(4);
        direction = irandom_range(30, 160);
    }
}

instance_destroy();
