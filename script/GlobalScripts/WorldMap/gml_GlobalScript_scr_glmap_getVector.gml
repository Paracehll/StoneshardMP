function scr_glmap_getVector(arg0)
{
    switch (arg0)
    {
        case UnknownEnum.Value_0:
            return new Vector2(0, -1);
            break;
        
        case UnknownEnum.Value_1:
            return new Vector2(-1, 0);
            break;
        
        case UnknownEnum.Value_2:
            return new Vector2(1, 0);
            break;
        
        case UnknownEnum.Value_3:
            return new Vector2(0, 1);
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
