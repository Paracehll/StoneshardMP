function scr_states_duration_dec()
{
    var _target = argument[0];
    var _end_turn = argument[1];
    var _turns = 1;
    
    if (argument_count > 2)
        _turns = argument[2];
    
    with (_target)
    {
        buff_end_turn = _end_turn;
        var _buffsListSize = ds_list_size(buffs);
        var _is_stasis = scr_instance_exists_in_list(361);
        var i = _buffsListSize - 1;
        
        while (i >= 0)
        {
            if (is_delete)
                return false;
            
            var _buff = ds_list_find_value(buffs, i);
            
            if (!__is_undefined(_buff))
            {
                with (_buff)
                {
                    if (_end_turn)
                    {
                        if (have_duration && (!_is_stasis || _is_stasis == id))
                        {
                            duration -= _turns;
                            
                            if (duration < 1)
                                instance_destroy();
                        }
                        
                        is_next_turn = true;
                    }
                    else if (is_next_turn)
                    {
                        event_user(0);
                        is_next_turn = false;
                    }
                }
            }
            
            i--;
        }
    }
}

function scr_states_off(arg0)
{
    scr_states_duration_dec(id, true, 1000);
    scr_pain_change(id, -100);
    
    if (arg0)
    {
        var _bodyPartsMapSize = ds_map_size(Body_Parts_map);
        var _key = ds_map_find_first(Body_Parts_map);
        
        for (var _i = 0; _i < _bodyPartsMapSize; _i++)
        {
            var _wound = ds_map_find_value(Body_Parts_map, _key);
            ds_map_set(Body_Parts_map, _key, min(100, _wound + 100));
            _key = ds_map_find_next(Body_Parts_map, _key);
        }
    }
}

function scr_skills_duration_dec(arg0)
{
    with (o_skill)
    {
        if (owner == arg0)
            scr_map_kd_decrease();
    }
}
