if (!instance_exists(o_church_shardloght) && image_index > 6 && image_index < 7)
{
    with (instance_create_depth(x, y, 0, o_church_shardloght))
        light1 = other.light1;
}

draw_self();
