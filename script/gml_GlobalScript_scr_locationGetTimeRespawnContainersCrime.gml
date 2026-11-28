function scr_locationGetTimeRespawnContainersCrime(arg0, arg1)
{
    var _tileType = scr_globaltile_get("Type", arg0, arg1, "N/A");
    var _time = -1;
    
    if (_tileType != "N/A")
    {
        switch (_tileType)
        {
            case "Settlement":
                _time = 240;
                break;
        }
    }
    
    return _time;
}
