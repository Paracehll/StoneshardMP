function scr_dungeonGenFreePlaceForDebris(arg0, arg1, arg2)
{
    var _offsetX = 4;
    var _offsetY = 4;
    
    switch (arg2)
    {
        case "west":
            for (var _y = 0; _y < 5; _y++)
            {
                var _x = -_offsetX + 1;
                
                while (_x < 0)
                {
                    if (scr_dungeonGetTile(arg0 + _x, arg1 + _y).Type != "Null")
                        return false;
                    
                    _x++;
                }
            }
            
            break;
        
        case "east":
            for (var _y = 0; _y < 5; _y++)
            {
                for (var _x = 2; _x < (_offsetX + 1); _x++)
                {
                    if (scr_dungeonGetTile(arg0 + _x, arg1 + _y).Type != "Null")
                        return false;
                }
            }
            
            break;
        
        case "north":
            var _y = -_offsetY;
            
            while (_y < 0)
            {
                for (var _x = 0; _x < 5; _x++)
                {
                    if (scr_dungeonGetTile(arg0 + _x, arg1 + _y).Type != "Null")
                        return false;
                }
                
                _y++;
            }
            
            break;
        
        case "south":
            for (var _y = 3; _y < (2 + _offsetY); _y++)
            {
                for (var _x = 0; _x < 5; _x++)
                {
                    if (scr_dungeonGetTile(arg0 + _x, arg1 + _y).Type != "Null")
                        return false;
                }
            }
            
            break;
    }
    
    return true;
}
