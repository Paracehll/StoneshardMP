function scr_locationRoomEntityContainersInstanceDestroy(arg0)
{
    with (arg0)
    {
        scr_mp_clear_tiles(id);
        instance_destroy(id, false);
    }
}
