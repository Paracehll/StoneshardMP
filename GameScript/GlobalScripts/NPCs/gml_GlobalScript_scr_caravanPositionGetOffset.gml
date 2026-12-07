function scr_caravanPositionGetOffset(arg0, arg1)
{
    var _caravanOffsetX = 0;
    var _caravanOffsetY = 0;
    var _shoreDirection = scr_globaltile_get("ShoreDirection", arg0, arg1, "N/A");
    
    switch (_shoreDirection)
    {
        case "SouthWestOutside":
            _caravanOffsetX = -390;
            _caravanOffsetY = 650;
            break;
        
        case "NorthEastOutside":
            _caravanOffsetX = 260;
            break;
        
        case "NorthWestOutside":
            _caravanOffsetX = -390;
            _caravanOffsetY = -520;
            break;
        
        case "north":
            _caravanOffsetY = -260;
            break;
        
        case "west":
            _caravanOffsetX = -260;
            break;
        
        case "east":
            _caravanOffsetX = 260;
            break;
    }
    
    return [_caravanOffsetX, _caravanOffsetY];
}
