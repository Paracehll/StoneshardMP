var _ancestorsIndexesArray = ancestorsIndexesArray;
var _isExecuted = true;

with (o_churchbglayer)
    _isExecuted = is_execute;

with (o_spotlight)
{
    if (object_index == o_spotlight || object_is_array(object_index, _ancestorsIndexesArray))
        visible = _isExecuted || !position_meeting(x, y, o_churchbglayer);
}
