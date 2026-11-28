event_inherited();

if (animation_state == "ForceStart")
{
    scr_skill_set_animation(13297, "ForceLoop", 0, 0);
}
else if (animation_state == "ForceLoop")
{
    scr_skill_set_animation(13297, "ForceLoop", 0, 0);
}
else if (animation_state == "ForceEnd" || animation_state == "Swingaround" || animation_state == "Shout")
{
    if (animation_state == "ForceEnd")
    {
        with (o_destructive_force_mark)
            instance_destroy();
    }
    
    scr_skill_set_animation(2985, "Idle", 0, 0);
    is_life = true;
    scr_disable_lt();
}
