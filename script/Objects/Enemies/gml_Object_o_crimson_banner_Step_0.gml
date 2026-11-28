event_inherited();

if (HP <= 0 || !instance_exists(owner))
{
    with (instance_create_depth(x, y, 0, o_crimsonbanner_end))
    {
        image_speed = other.image_speed * 3;
        image_index = other.image_index;
    }
    
    instance_destroy();
}
