function scr_GetMobParametrExt(arg0, arg1)
{
    var array = global.enemy_balance_csv;
    
    for (var i = 0; i < array_length_2d(array, arg1); i++)
    {
        if (array[0][i] == arg0 && abs(string_to_real(array[arg1][i])) >= 0)
        {
            var value = array[arg1][i];
            
            if (value == "")
                return 0;
            
            if (string_letters(value) != "")
                return value;
            else
                return string_to_real(value);
        }
    }
    
    return 0;
}
