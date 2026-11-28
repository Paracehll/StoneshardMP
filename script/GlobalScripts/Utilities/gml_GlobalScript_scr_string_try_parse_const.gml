function scr_string_try_parse_const(arg0)
{
    if (__is_undefined(arg0))
        return undefined;
    
    if (is_string(arg0))
    {
        switch (arg0)
        {
            case "true":
                return true;
            
            case "false":
                return false;
            
            case "undefined":
                return undefined;
            
            case "infinity":
                return infinity;
        }
        
        var _asset = __asset_get_index(arg0);
        
        if (asset_get_type(_asset) == -1)
        {
            if (string_letters(arg0) != "")
                return arg0;
            
            try
            {
                return real(arg0);
            }
            catch (e)
            {
                return arg0;
            }
        }
        
        return _asset;
    }
    
    return arg0;
}
