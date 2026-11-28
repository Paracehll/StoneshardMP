function scr_pluralFormChoose(arg0, arg1)
{
    var _wordsArray = string_split_custom(arg1, " / ");
    var _word = "N/A";
    arg0 = abs(arg0);
    
    switch (global.language)
    {
        case 1:
            if (array_length(_wordsArray) >= 3)
            {
                var _numberMod10 = arg0 % 10;
                var _numberMod100 = arg0 % 100;
                
                if (_numberMod10 == 1 && _numberMod100 != 11)
                    _word = _wordsArray[0];
                else if (_numberMod10 >= 2 && _numberMod10 <= 4 && (_numberMod100 < 10 || _numberMod100 >= 20))
                    _word = _wordsArray[1];
                else
                    _word = _wordsArray[2];
            }
            else
            {
                _word = _wordsArray[0];
            }
            
            break;
        
        case 13:
            if (array_length(_wordsArray) >= 3)
            {
                if (arg0 == 1)
                    _word = _wordsArray[0];
                else if (arg0 >= 2 && arg0 <= 4)
                    _word = _wordsArray[1];
                else
                    _word = _wordsArray[2];
            }
            else
            {
                _word = _wordsArray[0];
            }
            
            break;
        
        case 2:
        case 4:
        case 5:
        case 8:
        case 9:
            if (array_length(_wordsArray) >= 2)
            {
                if (arg0 == 1)
                    _word = _wordsArray[0];
                else
                    _word = _wordsArray[1];
            }
            else
            {
                _word = _wordsArray[0];
            }
            
            break;
        
        default:
            _word = _wordsArray[0];
            break;
    }
    
    return _word;
}
