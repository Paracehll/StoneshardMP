function scr_bs_at(arg0, arg1, arg2)
{
    var arr = arg0;
    var i = arg1;
    
    if (!is_array(arr) || !is_real(i) || i < 0 || i >= array_length(arr))
        return arg2;
    
    return arr[i];
}
