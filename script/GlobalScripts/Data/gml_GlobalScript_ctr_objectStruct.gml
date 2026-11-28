function ctr_objectStruct(arg0, arg1 = 0, arg2 = 0, arg3 = 0, arg4 = 1, arg5 = 1, arg6 = "Unknow", arg7 = undefined) constructor
{
    static Clone = function()
    {
        var _paramCopy = scr_struct_copy(Parameters);
        return new ctr_objectStruct(Name, LocalX, LocalY, ImageIndex, ScaleX, ScaleY, Type, _paramCopy);
    };
    
    Name = arg0;
    LocalX = arg1;
    LocalY = arg2;
    ImageIndex = arg3;
    ScaleX = arg4;
    ScaleY = arg5;
    Type = arg6;
    Parameters = arg7;
}
