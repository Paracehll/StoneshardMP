scr_normalizeTileObject();
var _cellX = x div 26;
var _cellY = y div 26;
var _cellsX = image_xscale;
var _cellsY = image_yscale;

try
{
    for (var _i = 0; _i < _cellsX; _i++)
    {
        for (var _j = 0; _j < _cellsY; _j++)
        {
            var _x = _cellX + _i;
            var _y = _cellY + _j;
            wallgrid_add(_x, _y, 1);
        }
    }
}
catch (_error)
{
    __show_debug_message("Сould not find any instance o_controller");
}

instance_destroy();
