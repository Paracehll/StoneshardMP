var _meetingList = global.instancesList;
var _instancesArrayPrevious = instancesArray;
instance_position_list(mouse_x, mouse_y, 4063, _meetingList, false);
instance_position_list(mouse_x, mouse_y, 5289, _meetingList, false);
instance_position_list(mouse_x, mouse_y, 3804, _meetingList, false);
instance_position_list(mouse_x, mouse_y, 7093, _meetingList, false);
instance_position_list(mouse_x, mouse_y, 8969, _meetingList, false);
instancesArray = scr_instancesArraySortDepth(scr_list_copy_to_array(_meetingList), true);
__dsDebuggerListClear(_meetingList);

if (!array_equals(instancesArray, _instancesArrayPrevious))
{
    currentIndex = 0;
    currentInstance = -4;
    instancesArrayLength = array_length(instancesArray);
}

if (inputValue != 0)
{
    if (instancesArrayLength > 0)
    {
        currentIndex += inputValue;
        
        if (currentIndex < 0)
            currentIndex = instancesArrayLength - 1;
        else if (currentIndex >= instancesArrayLength)
            currentIndex = 0;
    }
    
    exit;
}

if (enterValue)
{
    if (instancesArrayLength > 0)
    {
        currentInstance = instancesArray[currentIndex];
        instancesArray = [];
        instancesArrayLength = 0;
        state = 1;
    }
    
    exit;
}
