function scr_enemy_get_index(arg0)
{
    var _array = global.enemy_balance_csv;
    var _size = array_length(_array);
    var _mob_index = -1;
    
    for (var i = 0; i < _size; i++)
    {
        if (_array[i][0] == arg0)
        {
            _mob_index = i;
            break;
        }
    }
    
    return _mob_index;
}
