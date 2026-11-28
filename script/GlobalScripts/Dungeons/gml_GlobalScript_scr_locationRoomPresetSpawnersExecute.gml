function scr_locationRoomPresetSpawnersExecute(arg0, arg1, arg2, arg3)
{
    var _spawnersArray = [];
    var _spawnersArrayLength = 0;
    
    with (arg0)
        array_push(_spawnersArray, id);
    
    _spawnersArray = scr_instancesArraySortID(_spawnersArray);
    _spawnersArrayLength = array_length(_spawnersArray);
    scr_locationRoomEntityInitDataSet(arg1, arg2, arg3);
    
    for (var _i = 0; _i < _spawnersArrayLength; _i++)
    {
        with (_spawnersArray[_i])
        {
            if (presetTag == arg3)
            {
                type = arg1;
                tag = arg2;
                presetTag = arg3;
                event_user(0);
                instance_destroy();
            }
        }
    }
    
    scr_locationRoomEntityInitDataResetPrevious();
}
