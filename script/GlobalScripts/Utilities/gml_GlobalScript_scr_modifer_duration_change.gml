function scr_modifer_duration_change(arg0, arg1 = false)
{
    duration = min(duration + arg0, max_duration);
    
    if (arg1 && instance_exists(target) && !target.buffs_is_change)
        duration++;
}
