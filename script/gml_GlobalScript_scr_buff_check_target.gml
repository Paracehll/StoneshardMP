function scr_buff_check_target()
{
    var _target = argument[0];
    
    if (is_player(_target))
        _target = 5376;
    
    return _target;
}
