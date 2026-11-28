function scr_GetMobParametrSearchIndexSimple(arg0)
{
    var array = global.enemy_balance_csv;
    var _arrray_length = array_length(array[0]);
    
    for (var i = 0; i < _arrray_length; i++)
    {
        if (array[0][i] == arg0)
            return i;
    }
    
    return -4;
}
