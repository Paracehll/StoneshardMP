with (o_rock_toss)
    instance_destroy();

with (scr_guiAnimation(8353, 1, 1, false))
{
    isBlockActions = false;
    depth_update = false;
    depth = -y;
}

repeat (14)
{
    with (instance_create_depth(x + irandom_range(-5, 5), y + irandom_range(-5, 5), 0, o_boulder_toss_part))
    {
        direction = other.direction + random_range(-60, 60);
        speed = 5 + random(10);
        sprite_index = s_stoneparts;
        image_speed = 0;
        image_index = random(image_number);
    }
}

with (o_troll_rock_aoe_inducator)
    instance_destroy();

scr_camera_shake(random_range(5, 7));
