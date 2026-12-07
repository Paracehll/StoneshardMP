var _cellsX1 = cellX;
var _cellsY1 = cellY;
var _cellsX2 = cellX + cellsX;
var _cellsY2 = cellY + cellsY;
var _waterValue = waterValue;
var _seaValue = seaValue;

with (o_controller)
{
    if (_waterValue != 1)
    {
        astar_xadd_rectangle(newgrid, _cellsX1, _cellsY1, _cellsX2, _cellsY2, 4, 1000000, true, true);
        astar_xadd_rectangle(cleangrid, _cellsX1, _cellsY1, _cellsX2, _cellsY2, 4, 1000000, true, true);
    }
    
    ds_grid_set_region(waterGrid, _cellsX1, _cellsY1, _cellsX2 - 1, _cellsY2 - 1, _waterValue);
    ds_grid_set_region(seaGrid, _cellsX1, _cellsY1, _cellsX2 - 1, _cellsY2 - 1, _seaValue);
}

instance_destroy();
