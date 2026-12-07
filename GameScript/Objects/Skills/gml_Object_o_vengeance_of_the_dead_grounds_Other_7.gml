if (sprite_index == s_bonespikesNEW_warning_start)
{
    sprite_index = s_bonespikesNEW_warning_loop;
    scr_set_lt();
}

if (sprite_index == s_bonespikesNEW_hit)
{
    instance_destroy();
    
    if (!scr_tile_get_instance(x, y, 0, 0))
        instance_create_depth(x, y, depth, o_stone_spikes_vengeance);
}
