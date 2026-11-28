function scr_createSimpleObject(arg0 = sprite_index, arg1 = image_index, arg2 = image_speed)
{
    with (instance_create_depth(x, y, depth, o_simple_render))
    {
        sprite_index = arg0;
        image_index = arg1;
        image_speed = arg2;
    }
}
