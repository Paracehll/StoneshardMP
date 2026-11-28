function scr_locationRoomPresetFlagsResetersExecute(arg0)
{
    with (o_roomEntityFlagsHandler)
    {
        if (presetTag == arg0)
        {
            event_user(0);
            instance_destroy();
        }
    }
}
