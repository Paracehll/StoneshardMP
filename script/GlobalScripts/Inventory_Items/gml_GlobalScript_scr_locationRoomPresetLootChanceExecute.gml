function scr_locationRoomPresetLootChanceExecute(arg0, arg1, arg2, arg3 = 1)
{
    var _lootInstancesArray = scr_locationRoomEntityLootInstanceGet(arg0, arg1, arg2);
    var _lootInstancesArrayLength = array_length(_lootInstancesArray);
    _lootInstancesArray = scr_instancesArraySortID(_lootInstancesArray);
    
    for (var _i = 0; _i < _lootInstancesArrayLength; _i++)
    {
        with (_lootInstancesArray[_i])
        {
            if (chanceToDestroy != 0 && scr_chance_value(chanceToDestroy * arg3))
                scr_locationRoomEntityLootInstanceDestroy(id);
        }
    }
}
