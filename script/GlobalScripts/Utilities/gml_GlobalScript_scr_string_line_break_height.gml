function scr_string_line_break_height(arg0, arg1, arg2 = -1)
{
    var max_h = 230;
    var new_str = "";
    var w = contentWidth;
    var i = 0;
    var j = 0;
    var string_array = tmc_string_split(arg0, arg1);
    var count_str = string_count(arg1, arg0) + 1;
    
    while (count_str > 0)
    {
        var _str;
        _str[i] = string_array[i + 1];
        
        if (count_str != 1)
            _str[i] += arg1;
        
        var str_h = string_height_ext(new_str + _str[i], arg2, w * 2) / 2;
        
        if (str_h > max_h)
        {
            final_text[j] = new_str;
            j++;
            
            if (global.language == 3 || global.language == 11)
                new_str = _str[i];
            else
                new_str = string_replace(_str[i], "\n", "");
        }
        else
        {
            new_str += _str[i];
        }
        
        i++;
        count_str--;
    }
    
    var final_text;
    final_text[j] = new_str;
    return final_text;
}
