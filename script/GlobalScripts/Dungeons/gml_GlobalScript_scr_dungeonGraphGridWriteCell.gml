function scr_dungeonGraphGridWriteCell(arg0, arg1, arg2)
{
    var _newX = activeGridX + arg1[0];
    var _newY = activeGridY + arg1[1];
    scr_dungeonGraphGridSetActiveCell(_newX, _newY);
    ds_grid_get(graphGrid, _newX, _newY).X = _newX;
    ds_grid_get(graphGrid, _newX, _newY).Y = _newY;
    ds_grid_get(graphGrid, _newX, _newY).Collision = true;
    gridId++;
    ds_grid_get(graphGrid, _newX, _newY).Name = string(gridId);
    scr_dungeonCreateRoomNode(floorGraph, ds_grid_get(graphGrid, _newX, _newY).Name);
    scr_dungeonAddRoomEdge(floorGraph, ds_grid_get(graphGrid, _newX, _newY).Name, scr_dungeonGetMirrowDirection(arg1[2], true), arg2, true);
    array_push(arg0, ds_grid_get(graphGrid, _newX, _newY));
}
