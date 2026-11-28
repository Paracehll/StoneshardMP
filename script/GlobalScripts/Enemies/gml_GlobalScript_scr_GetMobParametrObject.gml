function scr_GetMobParametrObject(arg0, arg1)
{
    var array = global.enemy_balance_csv;
    var _size = array_length(array);
    mobIndex = -1;
    
    for (var i = 0; i < _size; i++)
    {
        if (array[i][2] == arg0)
        {
            mobIndex = i;
            break;
        }
    }
    
    if (mobIndex == -1)
    {
        show_message_async(arg0);
        return 0;
    }
    
    return scr_GetMobParametrString(arg1);
}
