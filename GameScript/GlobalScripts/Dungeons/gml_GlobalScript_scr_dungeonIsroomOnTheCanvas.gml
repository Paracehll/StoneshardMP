function scr_dungeonIsroomOnTheCanvas(arg0)
{
    var _size = ds_list_size(floorRoomsList);
    
    for (var i = 0; i < _size; i++)
    {
        var _obj = ds_list_find_value(floorRoomsList, i);
        
        if (_obj == arg0)
            return true;
    }
    
    return false;
}
