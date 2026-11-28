if (!guiDestroyed)
{
    with (o_invisible_skill)
    {
        play_cancel_sound = false;
        event_user(15);
    }
    
    is_execute = true;
    category = "all";
    event_user(1);
    is_delete = true;
    event_user(3);
    instance_destroy();
}
