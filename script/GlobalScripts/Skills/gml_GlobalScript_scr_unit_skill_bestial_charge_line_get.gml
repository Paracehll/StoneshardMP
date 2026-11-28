function scr_unit_skill_bestial_charge_line_get(arg0, arg1, arg2 = 5)
{
    var _result = [];
    var _owner_x = arg0.x;
    var _owner_y = arg0.y;
    var _target_x = arg1.x;
    var _target_y = arg1.y;
    var _range = arg2 * 26;
    var _dir = point_direction(_owner_x, _owner_y, _target_x, _target_y);
    var _dist = point_distance(_owner_x, _owner_y, _target_x, _target_y);
    _dist = max(_range, _dist);
    var _final_x = _owner_x + (dcos(_dir) * _dist);
    var _final_y = _owner_y - (dsin(_dir) * _dist);
    var _list = scr_bresenhams_line_get_list(_owner_x, _owner_y, _final_x, _final_y);
    var _count = 0;
    var _list_count = ds_list_size(_list);
    var _prev_x = -1;
    var _prev_y = -1;
    _count = 0;
    
    for (var i = 0; i < _list_count; i += 2)
    {
        var _x = ds_list_find_value(_list, i);
        var _y = ds_list_find_value(_list, i + 1);
        _x = scr_round_cell(_x * 26) + 13;
        _y = scr_round_cell(_y * 26) + 13;
        
        if (_prev_x != -1)
        {
            _dir = point_direction(_prev_x, _prev_y, _x, _y);
            _dir = floor((_dir / 45) + 0.5) * 45;
        }
        
        array_push(_result, _x, _y);
        _prev_x = _x;
        _prev_y = _y;
        _count++;
    }
    
    if (_count < arg2)
    {
        var _dir_x = dcos(_dir) * 26;
        var _dir_y = -dsin(_dir) * 26;
        
        repeat (arg2 - _count)
        {
            var _x = _prev_x + _dir_x;
            var _y = _prev_y + _dir_y;
            array_push(_result, scr_round_cell(_x) + 13, scr_round_cell(_y) + 13);
        }
    }
    
    return _result;
}
