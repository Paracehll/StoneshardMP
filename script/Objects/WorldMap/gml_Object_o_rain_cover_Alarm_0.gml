scr_normalizeTileObject();
var _cellX = x div 26;
var _cellY = y div 26;
var _cellsX = image_xscale;
var _cellsY = image_yscale;

with (o_controller)
{
    for (var _i = 0; _i < _cellsX; _i++)
    {
        for (var _j = 0; _j < _cellsY; _j++)
            ds_grid_set(treesGrid, _cellX + _i, _cellY + _j, 1);
    }
}

instance_destroy();
