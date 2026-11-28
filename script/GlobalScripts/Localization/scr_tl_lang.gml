function scr_tl_lang()
{
    var _l = 2;
    
    if (variable_global_exists("language") && is_numeric(global.language))
        _l = round(global.language);
    
    if (_l < 1 || _l > 12)
        _l = 2;
    
    return _l;
}
