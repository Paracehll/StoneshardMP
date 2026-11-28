function scr_locationRoomEntityStuffInstanceDestroy(arg0)
{
    with (arg0)
    {
        customDestroy();
        instance_destroy(id, false);
    }
}
