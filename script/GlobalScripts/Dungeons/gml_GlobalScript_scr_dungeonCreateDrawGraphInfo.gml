function scr_dungeonCreateDrawGraphInfo(arg0)
{
    var coordsGrid = __dsDebuggerGridCreate(arg0, arg0);
    ds_grid_clear(coordsGrid, false);
    
    for (var _gridX = 0; _gridX < arg0; _gridX++)
    {
        for (var _gridY = 0; _gridY < arg0; _gridY++)
            ds_grid_set(coordsGrid, _gridX, _gridY, new ctr_cell());
    }
    
    return coordsGrid;
}
