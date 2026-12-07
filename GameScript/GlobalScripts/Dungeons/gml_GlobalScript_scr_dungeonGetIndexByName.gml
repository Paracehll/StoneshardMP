function scr_dungeonGetIndexByName(arg0)
{
    switch (arg0)
    {
        case "south":
            return UnknownEnum.Value_3;
            break;
        
        case "west":
            return UnknownEnum.Value_2;
            break;
        
        case "east":
            return UnknownEnum.Value_1;
            break;
        
        case "north":
            return UnknownEnum.Value_0;
            break;
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3
}
