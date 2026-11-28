function scr_skill_open_from_array(arg0)
{
    var _skill_array = arg0;
    
    for (var i = 0; i < array_length(_skill_array); i++)
    {
        for (var j = 1; j < array_length(_skill_array[i]); j++)
        {
            var _skill = _skill_array[i];
            
            with (_skill[j])
                is_lock = false;
        }
    }
}

function scr_skill_open_from_array1d(arg0)
{
    var _skill_array = arg0;
    
    for (var i = 0; i < array_length(_skill_array); i++)
    {
        if (!is_string(_skill_array[i]))
        {
            with (_skill_array[i])
                is_lock = false;
        }
    }
}
