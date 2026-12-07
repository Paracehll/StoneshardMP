function scr_dungeonGetConnectType(arg0, arg1)
{
    var _connectType = "NA";
    
    if (arg0 == "big" && arg1 == "big")
        _connectType = "big_and_big";
    
    if (arg0 == "bigCave" && arg1 == "bigCave")
        _connectType = "big_and_big_cave";
    
    if (arg0 == "small" && arg1 == "small")
        _connectType = "small_and_small";
    
    if (arg0 == "mid" && arg1 == "mid")
        _connectType = "mid_and_mid";
    
    if ((arg0 == "mid" && arg1 == "small") || (arg0 == "small" && arg1 == "mid"))
        _connectType = "mid_and_small";
    
    if ((arg0 == "small" && arg1 == "big") || (arg0 == "big" && arg1 == "small"))
        _connectType = "big_and_small";
    
    if ((arg0 == "mid" && arg1 == "big") || (arg0 == "big" && arg1 == "mid"))
        _connectType = "big_and_mid";
    
    return _connectType;
}
