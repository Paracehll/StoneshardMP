function scr_enemy_priority_grid_get_cell(arg0, arg1)
{
    if (array_length(tileArray) == 0)
        return -4;
    
    var _xx = ((arg0 / 26) - grid_x) + VSN;
    var _yy = ((arg1 / 26) - grid_y) + VSN;
    
    if (_xx < array_height_2d(tileArray) && _yy < array_length_2d(tileArray, 0) && _xx >= 0 && _yy >= 0)
        return tileArray[_xx][_yy];
}
