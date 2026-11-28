function scr_instancesArraySortID(arg0)
{
    static _compareFunction = function(arg0, arg1)
    {
        return sign(real(arg0.id) - real(arg1.id));
    };
    
    array_sort(arg0, _compareFunction);
    return arg0;
}
