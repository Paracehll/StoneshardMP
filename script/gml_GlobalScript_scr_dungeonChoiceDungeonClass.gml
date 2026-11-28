function scr_dungeonChoiceDungeonClass(arg0 = global.playerGridX, arg1 = global.playerGridY, arg2)
{
    var _subtype = scr_globaltile_get("Subtype", arg0, arg1);
    var _class;
    
    switch (_subtype)
    {
        case "Bastion":
            _class = "Bastion";
            break;
        
        case "Crypt":
            _class = "Crypt";
            break;
        
        case "Cave":
            var _location = scr_globaltile_get("Location", arg0, arg1);
            
            switch (_location)
            {
                case "Cave01":
                case "Cave02":
                case "Cave05":
                case "Cave06":
                case "Cave09":
                    var _classArray = ["Cavern", "Owergrown"];
                    
                    if (arg2 == 4)
                        array_delete(_classArray, 0, 1);
                    
                    if (arg2 > 3)
                        array_push(_classArray, "Spiders");
                    
                    _class = _classArray[irandom(array_length(_classArray) - 1)];
                    break;
                
                case "Cave04":
                    _class = "Owergrown";
                    break;
                
                case "Cave03":
                    _class = "CaveBandits";
                    break;
                
                case "Cave07":
                    _class = "MineAbandoned";
                    break;
                
                case "Cave10":
                    if (arg2 == 1)
                        _class = "MineBandits";
                    else
                        _class = choose("MineAbandoned", "MineBandits");
                    
                    break;
                
                case "Cave08":
                    _class = "MineBandits";
                    break;
                
                default:
                    _class = "N/A";
                    break;
            }
            
            break;
        
        case "Church":
            _class = "Church";
            break;
        
        default:
            _class = "N/A";
            break;
    }
    
    return _class;
}
