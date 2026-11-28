function scr_animation_blocker_delete(arg0 = id)
{
    with (o_animation_blocker)
    {
        if (owner == arg0)
            instance_destroy();
    }
}
