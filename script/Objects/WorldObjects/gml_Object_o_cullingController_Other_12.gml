update = false;
previousCameraX = -10000;
previousCameraY = -10000;
instance_activate_all();

for (var _i = 0; _i < hiddenInstancesListSize; _i++)
{
    var _instance = ds_list_find_value(hiddenInstancesList, _i);
    
    if (instance_exists(_instance))
        _instance.visible = true;
}

__dsDebuggerListClear(deactivatedInstancesList);
__dsDebuggerListClear(hiddenInstancesList);
deactivatedInstancesListSize = 0;
hiddenInstancesListSize = 0;
alarm[0] = -1;
