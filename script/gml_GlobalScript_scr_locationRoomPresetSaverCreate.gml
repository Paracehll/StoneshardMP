function scr_locationRoomPresetSaverCreate(arg0, arg1, arg2)
{
    var _saverID = instance_create_depth(-50, -50, 0, o_roomEntitySaver);
    
    with (_saverID)
    {
        locationTag = arg0;
        roomTag = arg1;
        presetTag = arg2;
    }
}
