function Vector2(arg0, arg1, arg2 = 0) constructor
{
    static Clone = function()
    {
        return new Vector2(x, y, distance);
    };
    
    x = arg0;
    y = arg1;
    distance = arg2;
}
