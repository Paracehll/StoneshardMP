function scr_GetMobParametrString(arg0)
{
    var array = global.enemy_balance_csv;
    
    for (var i = 0; i < array_length_2d(array, mobIndex); i++)
    {
        if (array[0][i] == arg0)
            return string(array[mobIndex][i]);
    }
    
    return 0;
}
