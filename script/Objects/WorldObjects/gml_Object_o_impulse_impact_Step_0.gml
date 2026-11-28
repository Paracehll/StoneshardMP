if (image_index > luft && !is_created && instance_exists(owner))
{
    var target = scr_tile_get_instance(xx, yy, 0, 0);
    
    if (instance_exists(target) && scr_can_be_broken(target))
    {
        if (scr_skill_check_target_repeat(target))
            event_user(1);
    }
    
    is_created = true;
}
