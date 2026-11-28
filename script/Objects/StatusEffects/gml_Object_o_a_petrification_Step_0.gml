if (instance_exists(target))
{
    depth = target.depth - 1;
    
    if (scr_instance_exists_in_list(5928, target.buffs))
    {
        event_inherited();
        scr_custom_loop_animation(5, 5, image_speed);
    }
}
