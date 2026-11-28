function GlmapObjStruct(arg0, arg1, arg2, arg3, arg4, arg5, arg6 = -4, arg7, arg8, arg9 = 1, arg10 = new Range(1, 5), arg11 = "None", arg12 = 4, arg13 = -4, arg14 = -4) constructor
{
    static Clone = function()
    {
        return new GlmapObjStruct(type, subtype, class, location, _room, object, spriteIndex, imageIndex, roadConnector, tier, mobTier, owner, su, defaultFilter, preset);
    };
    
    type = arg0;
    subtype = arg1;
    class = arg2;
    location = arg3;
    _room = arg4;
    object = arg5;
    spriteIndex = arg6;
    imageIndex = arg7;
    roadConnector = arg8;
    tier = arg9;
    mobTier = arg10;
    owner = arg11;
    su = arg12;
    defaultFilter = arg13;
    preset = arg14;
}
