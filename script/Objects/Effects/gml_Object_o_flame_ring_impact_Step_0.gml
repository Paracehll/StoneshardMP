if (image_index > luft && !is_created && instance_exists(owner))
{
    var target = scr_tile_get_instance(xx, yy, 0, 0);
    
    if (!target)
    {
        instance_create_depth((xx - 13) + irandom_range(-5, 5), (yy - 13) + irandom_range(-5, 5), 0, o_burning_decails);
        var dur = (3 * (owner.Magic_Power + owner.Pyromantic_Power)) / 100;
        var _dir = point_direction(owner.x, owner.y, x, y);
        scr_create_fire_on_tile(xx + irandom_range(-5, 5), yy + irandom_range(-5, 5), id, dur);
    }
    else if (instance_exists(target) && scr_can_be_broken(target))
    {
        if (scr_skill_check_target_repeat(target))
            event_user(1);
    }
    
    is_created = true;
}
