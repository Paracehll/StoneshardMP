function scr_GetMobParametrSearchIndex(arg0)
{
    var array = global.enemy_balance_csv;
    
    for (var i = 0; i < array_length(array[mobIndex]); i++)
    {
        if (array[0][i] == arg0)
            return i;
    }
    
    return 0;
}
