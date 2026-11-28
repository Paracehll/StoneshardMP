if (instance_exists(target))
{
    with (scr_skill_create_impact(target.x, target.y, 1699))
        image_angle = 0;
}
else
{
    instance_destroy();
}
