function scr_locationRoomEntityTriggersInstanceDestroy(arg0)
{
    with (arg0)
    {
        if (instance_is(id, 9495))
            event_user(1);
        else
            instance_destroy();
    }
}
