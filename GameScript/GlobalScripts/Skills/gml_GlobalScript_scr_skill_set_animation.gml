function scr_skill_set_animation(arg0, arg1, arg2 = true, arg3 = true, arg4 = false)
{
    spr = arg0;
    sprite_index = spr;
    image_index = 0;
    image_speed = 1;
    is_life = false;
    animation_state = arg1;
    
    if (arg2 && HP >= 1)
        scr_animation_blocker_create();
    
    if (arg3)
        scr_set_hl();
    
    if (arg4)
        scr_set_lt();
    
    return id;
}
