function scr_skill_category_set_KD()
{
    var _value = 0.5;
    
    if (argument_count > 1)
        _value = argument[1];
    
    for (var i = 0; i < array_length(argument[0].skill); i++)
    {
        if (!is_string(argument[0].skill[i]))
        {
            with (argument[0].skill[i])
            {
                if (!object_is_ancestor(object_index, o_skill_passive))
                {
                    var _kd = scr_get_value_Dmap(skill, "KD") - math_round(maxKD * _value);
                    
                    if (_kd < 0)
                        _kd = 0;
                    
                    scr_set_kd(skill, "KD", _kd);
                    
                    with (child_skill)
                        scr_set_kd(skill, "KD", _kd);
                }
            }
        }
    }
}
