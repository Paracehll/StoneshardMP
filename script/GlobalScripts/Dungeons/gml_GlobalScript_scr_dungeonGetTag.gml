function scr_dungeonGetTag(arg0, arg1)
{
    var _tag = "";
    
    switch (arg0)
    {
        case "Bastion":
        case "Catacombs":
        case "Church":
            switch (arg1)
            {
                case "north":
                    _tag = "mid_and_mid_down";
                    break;
                
                case "south":
                    _tag = "mid_and_mid_up";
                    break;
                
                case "west":
                case "east":
                    _tag = "mid_and_mid";
                    break;
            }
            
            break;
        
        case "Crypt":
        case "Cave":
            switch (arg1)
            {
                case "north":
                    _tag = "big_and_big_down";
                    break;
                
                case "south":
                    _tag = "big_and_big_up";
                    break;
                
                case "west":
                case "east":
                    _tag = "big_and_big";
                    break;
            }
            
            break;
    }
    
    return _tag;
}
