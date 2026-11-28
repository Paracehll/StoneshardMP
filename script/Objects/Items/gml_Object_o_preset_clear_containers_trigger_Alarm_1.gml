event_inherited();
var _containersInstancesArray = scr_instanceGetCulledArray(ancestorsIndexesArray, 1, scr_locationRoomEntityContainersInstanceGet());
var _containersInstancesArrayLength = array_length(_containersInstancesArray);
var _containersAreReady = (_containersInstancesArrayLength == 0) ? true : conditionAll;

for (var _i = 0; _i < _containersInstancesArrayLength; _i++)
{
    var _containerID = _containersInstancesArray[_i];
    
    if (_containerID.roomEntityPresetTag == roomEntityPresetTag && object_is_array(_containerID.object_index, ancestorsIndexesArray))
    {
        if (conditionAll)
        {
            if (!_containerID.is_execute)
            {
                _containersAreReady = false;
                break;
            }
        }
        else if (_containerID.is_execute)
        {
            _containersAreReady = true;
            break;
        }
    }
}

if (_containersAreReady)
    instance_destroy();
