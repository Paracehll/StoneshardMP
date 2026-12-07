function scr_dungeon_debug_draw_minimap()
{
    var _graphGrid = o_dungeon_controller.graphGrid;
    var _gridWidth = ds_grid_width(_graphGrid);
    var _gridHeight = ds_grid_height(_graphGrid);
    var _cellSize = 12;
    var _startX = 65;
    var _startY = 350;
    
    for (var _y = 0; _y < _gridHeight; _y++)
    {
        for (var _x = 0; _x < _gridWidth; _x++)
        {
            var _cell = ds_grid_get(_graphGrid, _x, _y);
            
            if (_cell.Collision)
                draw_set_color(c_green);
            else
                continue;
            
            if (_cell.Name == "0")
                draw_set_color(c_red);
            
            var _cellX = _startX + (_x * _cellSize);
            var _cellY = _startY + (_y * _cellSize);
            draw_rectangle(_cellX, _cellY, _cellX + _cellSize, _cellY + _cellSize, false);
            draw_set_color(c_black);
            draw_rectangle(_cellX + 1, _cellY + 1, (_cellX + _cellSize) - 1, (_cellY + _cellSize) - 1, true);
            draw_set_color(c_white);
        }
    }
}
