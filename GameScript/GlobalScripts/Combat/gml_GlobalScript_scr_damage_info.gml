function scr_damage_info(arg0, arg1, arg2, arg3 = 16777215)
{
    if (!global.damageinfo)
        exit;
    
    if (!is_string(arg1))
        arg1 = ceil(arg1);
    
    var _damageID = -4;
    
    with (arg0)
    {
        var _offsetX = 0;
        var _offsetY = 0;
        
        if (object_is(object_index, 3295) || object_is(object_index, 3340))
            _offsetX = 25;
        
        if (!scr_isInFog(x, y, false, true))
        {
            var _x = x + _offsetX;
            var _y = (y + _offsetY) - 26;
            
            if (arg2)
            {
                _x += irandom_range(-7, 7);
                _y += -20;
            }
            
            _damageID = instance_create_depth(_x, _y, depth - 1, o_damage);
            
            with (_damageID)
            {
                damage = arg1;
                crit_effect = arg2;
                col_dmg = arg3;
            }
        }
    }
    
    return _damageID;
}
