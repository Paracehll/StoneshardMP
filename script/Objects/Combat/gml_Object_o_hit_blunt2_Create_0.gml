repeat (random_range(10, 20))
{
    with (instance_create_depth(x, y, depth - 90, o_bluntative))
    {
        image_angle = random(360);
        direction = random(360);
        start_speed = random_range(5, 10);
        speed = start_speed;
    }
}

instance_destroy();
