var _containersArray = scr_locationRoomEntityContainersInstanceGet("N/A", "N/A", roomEntityPresetTag);
var _containersArrayLength = array_length(_containersArray);

for (var _i = 0; _i < _containersArrayLength; _i++)
{
    with (_containersArray[_i])
    {
        if (instance_is(id, 1915))
        {
            image_index = 0;
            image_speed = 0;
        }
    }
}
