function crt_sigil(arg0, arg1 = []) constructor
{
    static AddChildren = function(arg0)
    {
        array_push(Childrens, arg0);
    };
    
    static RemoveChildren = function(arg0)
    {
        var _size = array_length(Childrens);
        var i = _size - 1;
        
        while (i >= 0)
        {
            if (arg0 == Childrens[i])
                array_delete(Childrens, i, 1);
            
            i--;
        }
    };
    
    Id = arg0;
    Childrens = arg1;
}
