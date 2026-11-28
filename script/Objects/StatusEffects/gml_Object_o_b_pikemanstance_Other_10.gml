if (instance_exists(target))
{
    if (target.xx == target_x && target.yy == target_y)
        scr_modifer_duration_change(2);
    
    target_x = target.xx;
    target_y = target.yy;
}

event_inherited();
