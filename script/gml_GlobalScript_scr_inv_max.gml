function scr_inv_max(arg0)
{
    var maxim = 0;
    
    with (o_inv_slot)
    {
        if (equipped)
        {
            var respond = ds_map_find_value(data, arg0);
            
            if (!__is_undefined(respond))
            {
                if (real(respond) > maxim)
                    maxim = real(respond);
            }
        }
    }
    
    return maxim;
}
