function scr_dungeonGetPrefixByType(arg0, arg1)
{
    var _prefix = "";
    var _floorPrefix = "";
    
    switch (arg0)
    {
        case "Crypt":
            _prefix = "r_prc_";
            break;
        
        case "Bastion":
            _prefix = "r_prb_";
            break;
        
        case "Cave":
            _prefix = "r_prcav_";
            break;
        
        case "Church":
        case "Catacombs":
            _prefix = "r_prcat_";
            _floorPrefix = (arg1 == ((0 || global.playerGridX == -4) ? 3 : 1)) ? "f1_" : "f2_";
            break;
    }
    
    return _prefix + _floorPrefix;
}
