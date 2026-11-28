function scr_dungeonGetRoomFreeCollision(arg0)
{
    var _centerX = arg0.X + (arg0.Width div 2);
    var _centerY = arg0.Y + (arg0.Height div 2);
    
    if (astar_get_cell(o_controller.newgrid, _centerX, _centerY) == 0)
        return new Vector2(_centerX, _centerY);
    
    var _startX = arg0.X;
    var _startY = arg0.Y;
    var _width = _startX + arg0.Width;
    var _height = _startY + arg0.Height;
    
    for (var _x = _startX; _x < _width; _x++)
    {
        for (var _y = _startY; _y < _height; _y++)
        {
            if (astar_get_cell(o_controller.newgrid, _x, _y) == 0)
                return new Vector2(_x, _y);
        }
    }
    
    return new Vector2(0, 0);
}
