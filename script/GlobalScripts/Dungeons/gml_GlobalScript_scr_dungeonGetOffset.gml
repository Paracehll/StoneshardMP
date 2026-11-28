function scr_dungeonGetOffset(arg0, arg1)
{
    var _vector = {};
    
    switch (arg0)
    {
        case "mid_and_mid_down":
        case "big_and_big_down":
        case "mid_and_mid_up":
        case "big_and_big_up":
            _vector = new Vector2(-1, -1);
            break;
        
        case "big_and_big":
        case "mid_and_mid":
            switch (arg1)
            {
                case "west":
                    _vector = new Vector2(-1, -2);
                    break;
                
                case "east":
                    _vector = new Vector2(0, -2);
                    break;
            }
            
            break;
    }
    
    return _vector;
}
