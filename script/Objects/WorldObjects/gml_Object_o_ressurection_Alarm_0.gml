if (instance_exists(owner))
{
    if (is_player(owner))
    {
        target = instance_nearest(x, y, o_corpse);
        unit_sprite = target.enemy_default_sprite;
        unit_object = target.enemy_object_index;
        unit_image_index = target.enemy_image_index;
    }
    else
    {
        unit_object = target.enemy_object_index;
        unit_sprite = target.enemy_default_sprite;
        unit_image_index = target.enemy_image_index;
    }
}
else
{
    instance_destroy();
}
