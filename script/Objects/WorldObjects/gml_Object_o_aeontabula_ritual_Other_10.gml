with (instance_create_depth(x, y, depth, o_aeontabula_crypt))
{
    sprite_index = s_ritual_aeontabula_end;
    image_speed = other.image_speed;
    image_index = other.image_index;
    scr_set_hl();
}

instance_destroy();
