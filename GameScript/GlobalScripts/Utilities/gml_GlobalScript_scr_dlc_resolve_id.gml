function scr_dlc_product_resolve_id(arg0)
{
    if (steam_initialised())
    {
        switch (arg0)
        {
            case UnknownEnum.Value_0:
                return 1230230;
            
            case UnknownEnum.Value_1:
                return 3423690;
            
            case UnknownEnum.Value_2:
                return 4506760;
            
            case UnknownEnum.Value_3:
                return 4716860;
        }
    }
    else if (galaxy_initialised() || os_type == os_linux)
    {
        switch (arg0)
        {
            case UnknownEnum.Value_0:
                return UnknownEnum.Value_1998643040;
            
            case UnknownEnum.Value_1:
                return UnknownEnum.Value_1411869440;
        }
    }
    else if (epicgames_initialised())
    {
        switch (arg0)
        {
            case UnknownEnum.Value_1:
                return "5f6a15fc26d4402faed5b0fb05987e70";
        }
    }
    
    return undefined;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3,
    Value_1411869440 = 1411869440,
    Value_1998643040 = 1998643040
}
