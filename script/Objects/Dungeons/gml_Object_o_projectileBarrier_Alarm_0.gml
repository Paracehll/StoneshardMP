scr_normalizeTileObject();
var _x1 = x div 26;
var _y1 = y div 26;
var _x2 = _x1 + (sprite_width div 26);
var _y2 = _y1 + (sprite_height div 26);

with (o_controller)
{
    var w = ds_grid_width(wallgrid);
    var h = ds_grid_height(wallgrid);
    _x1 = clamp(_x1, 0, w - 1);
    _y1 = clamp(_y1, 0, h - 1);
    _x2 = clamp(_x2, 0, w - 1);
    _y2 = clamp(_y2, 0, h - 1);
    
    for (var i = _x1; i < _x2; i++)
    {
        for (var j = _y1; j < _y2; j++)
            wallgrid_add(i, j, 2, false);
    }
}

instance_destroy();
