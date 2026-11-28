function scr_locationRoomEntityDoorsInstanceDestroy(arg0)
{
    with (arg0)
    {
        event_user(14);
        event_user(9);
        scr_mp_clear_tiles(id);
        instance_destroy(id, false);
    }
}
