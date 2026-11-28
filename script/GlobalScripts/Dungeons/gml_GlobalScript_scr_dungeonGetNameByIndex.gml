function scr_dungeonGetNameByIndex(arg0)
{
    switch (arg0)
    {
        case UnknownEnum.Value_3:
            return "south";
            break;
        
        case UnknownEnum.Value_2:
            return "west";
            break;
        
        case UnknownEnum.Value_1:
            return "east";
            break;
        
        case UnknownEnum.Value_0:
            return "north";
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
