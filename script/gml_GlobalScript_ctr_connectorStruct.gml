function ctr_connectorStruct(arg0, arg1, arg2, arg3, arg4, arg5, arg6 = false, arg7 = false, arg8 = false, arg9 = false) constructor
{
    static Clone = function()
    {
        return new ctr_connectorStruct(Id, X, Y, Type, Size, Modified, HasCorridor, IsSecret, HasDoor, IsDebrice);
    };
    
    Id = arg0;
    X = arg1;
    Y = arg2;
    Type = arg3;
    Size = arg4;
    Modified = arg5;
    HasCorridor = arg6;
    IsSecret = arg7;
    HasDoor = arg8;
    IsDebrice = arg9;
}
