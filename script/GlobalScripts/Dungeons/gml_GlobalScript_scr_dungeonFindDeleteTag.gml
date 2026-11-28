function scr_dungeonFindDeleteTag(arg0, arg1)
{
    switch (arg1.Type)
    {
        case "west":
            for (var _y = 0; _y < 3; _y++)
            {
                if (scr_dungeonIsDeleteTile(arg0, arg1.X + 1, arg1.Y + _y))
                    scr_dungeonFloodFillDeleteTrigger(arg0, arg1.X + 1, arg1.Y + _y);
            }
            
            break;
        
        case "east":
            for (var _y = 0; _y < 3; _y++)
            {
                if (scr_dungeonIsDeleteTile(arg0, arg1.X - 1, arg1.Y + _y))
                    scr_dungeonFloodFillDeleteTrigger(arg0, arg1.X - 1, arg1.Y + _y);
            }
            
            break;
        
        case "south":
            for (var _x = 0; _x < 3; _x++)
            {
                for (var _y = -2; _y < 0; _y++)
                {
                    if (scr_dungeonIsDeleteTile(arg0, arg1.X + _x, arg1.Y + _y))
                        scr_dungeonFloodFillDeleteTrigger(arg0, arg1.X + _x, arg1.Y + _y);
                }
            }
            
            break;
        
        case "north":
            for (var _x = 0; _x < 3; _x++)
            {
                for (var _y = 0; _y < 3; _y++)
                {
                    if (scr_dungeonIsDeleteTile(arg0, arg1.X + _x, arg1.Y + _y))
                        scr_dungeonFloodFillDeleteTrigger(arg0, arg1.X + _x, arg1.Y + _y);
                }
            }
            
            break;
    }
}
