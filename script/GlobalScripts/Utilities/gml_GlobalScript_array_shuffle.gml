function array_shuffle(arg0)
{
    static _compareFunction = function(arg0, arg1)
    {
        return choose(-1, 1);
    };
    
    array_sort(arg0, _compareFunction);
    return arg0;
}
