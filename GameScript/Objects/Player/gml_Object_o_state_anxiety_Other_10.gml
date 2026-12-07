var _array = [];
var _count = 0;

with (o_skill_ico)
{
    if (!is_open)
        continue;
    
    var _category = scr_get_value_Dmap(skill, "Category");
    
    if (_category != 0 && ds_list_find_index(_category, "Attack") >= 0)
    {
        array_push(_array, id);
        _count++;
    }
}

var _kd_chance = 50 - scr_atr("Morale");

if (_count > 0 && scr_chance_value(_kd_chance))
{
    with (_array[random(_count - 1)])
    {
        var _current_kd = scr_get_value_Dmap(skill, "KD");
        
        if (_current_kd >= 0)
        {
            if (_current_kd == 0)
                _current_kd = 1;
            
            scr_set_kd(skill, "KD", max(0, _current_kd + 1));
            
            with (child_skill)
                scr_set_kd(skill, "KD", max(0, _current_kd + 1));
        }
    }
}
