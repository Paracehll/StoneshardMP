function scr_nearest_in_array(arg0, arg1)
{
    var _xxx = x;
    
    if (!is_array(arg0))
        return instance_nearest(_xxx, y, arg0);
    
    var _target_array = [];
    var _min_value = -4;
    var _nearest = _min_value;
    var _size = array_length(arg0);
    
    if (!arg1)
    {
        for (var i = 0; i < _size; i++)
        {
            var _target = arg0[i];
            
            if (instance_exists(_target))
            {
                _nearest = instance_nearest(_xxx, y, _target);
                
                if (_nearest && instance_exists(_nearest) && _nearest.state != "KO")
                    array_push(_target_array, _nearest);
            }
        }
    }
    else
    {
        var _id = id;
        var _VSN = VSN;
        var _owner = owner;
        var _subfaction_key = subfaction_key;
        
        for (var i = 0; i < _size; i++)
        {
            var _list = scr_faction_map_list_get(arg0[i]);
            
            if (_list != -4)
            {
                var _count = ds_list_size(_list);
                var j = 0;
                
                repeat (_count)
                {
                    with (ds_list_find_value(_list, j))
                    {
                        if (scr_tile_distance_fast(id, _id) <= _VSN && id != _id && HP > 0)
                        {
                            if (object_is_ancestor(object_index, o_summoned_entity) && (owner == _id || owner == _owner || (_subfaction_key == "Brigand" && !is_player(owner))))
                            {
                            }
                            else if (state != "KO" && state != "jailed" && !is_ignored_by_enemies)
                            {
                                array_push(_target_array, id);
                            }
                        }
                    }
                    
                    j++;
                }
            }
        }
    }
    
    return scr_enemy_get_priority_target(_target_array);
}
