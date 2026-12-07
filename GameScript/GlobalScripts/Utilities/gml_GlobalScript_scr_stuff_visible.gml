function scr_stuff_visible(arg0, arg1, arg2)
{
    if (!instance_exists(arg2))
        return false;
    
    if (!variable_instance_exists(arg2, "placelist"))
        return !scr_projectile_have_barriers(arg0, arg1, arg2.x, arg2.y);
    
    var _placelist = arg2.placelist;
    var _placelist_count = array_length(_placelist);
    var _is_visible = false;
    
    for (var i = 0; i < _placelist_count; i += 2)
    {
        if (!scr_projectile_have_barriers(arg0, arg1, arg2.x + (_placelist[i] * 26), arg2.y + (_placelist[i + 1] * 26)))
        {
            _is_visible = true;
            return _is_visible;
        }
    }
    
    return _is_visible;
}
