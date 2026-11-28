function scr_dungeonAddRoomOnCanvas(arg0)
{
    var _tilesArray = arg0.TilesArray;
    var _arraySize = array_length(_tilesArray);
    var _roomX = arg0.X;
    var _roomY = arg0.Y;
    var _canvasGrid = o_dungeon_controller.canvasGrid;
    arg0.Id = o_dungeon_controller.nodeId;
    o_dungeon_controller.nodeId++;
    
    for (var i = 0; i < _arraySize; i++)
    {
        with (_tilesArray[i])
        {
            if (Type != "Null")
                ds_grid_set(_canvasGrid, _roomX + X, _roomY + Y, self);
        }
    }
}
