function scr_locationRoomPresetSpawnersDestroy(arg0, arg1)
{
    with (arg0)
    {
        if (presetTag == arg1)
            instance_destroy();
    }
}
