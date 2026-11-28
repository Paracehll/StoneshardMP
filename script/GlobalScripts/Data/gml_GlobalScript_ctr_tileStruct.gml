function ctr_tileStruct(arg0, arg1, arg2, arg3 = []) constructor
{
    static Clone = function()
    {
        var _size = array_length(ObjectsArray);
        var _newObjectsArray = array_create(_size);
        
        for (var i = 0; i < _size; i++)
        {
            var _obj = ObjectsArray[i].Clone();
            _newObjectsArray[i] = _obj;
        }
        
        return new ctr_tileStruct(Type, X, Y, _newObjectsArray);
    };
    
    Type = arg0;
    X = arg1;
    Y = arg2;
    ObjectsArray = arg3;
}
