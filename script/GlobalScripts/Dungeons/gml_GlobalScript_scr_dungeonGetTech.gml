function scr_dungeonGetTech(arg0, arg1)
{
    var _direction = "";
    
    switch (arg1)
    {
        case "north":
            _direction = "Up";
            break;
        
        case "south":
            _direction = "Down";
            break;
        
        case "west":
            _direction = "Right";
            break;
        
        case "east":
            _direction = "Left";
            break;
    }
    
    return arg0 + "WrecksPreset_" + _direction;
}
