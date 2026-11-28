event_inherited();

if (!instance_exists(o_player))
    exit;

if (!can_skill_use)
    exit;

var _is_can_use = false;

if (instance_exists(target) && object_is_ancestor(target.object_index, o_enemy))
{
    if (scr_instance_exists_in_list(5912, target.buffs))
        _is_can_use = true;
}
else
{
    var i = -range;
    
    while (i < range)
    {
        var j = -range;
        
        while (j < range)
        {
            var _x = o_player.x + (26 * i);
            var _y = o_player.y + (26 * j);
            
            if (i == 0 && j == 0)
            {
            }
            else
            {
                var _inst = scr_tile_get_instance(_x, _y, 0, 0);
                
                if (_inst)
                {
                    if (instance_exists(_inst))
                    {
                        if (object_is_ancestor(_inst.object_index, o_enemy))
                        {
                            if (scr_instance_exists_in_list(5912, _inst.buffs))
                            {
                                _is_can_use = true;
                                break;
                            }
                        }
                    }
                }
            }
            
            j++;
        }
        
        i++;
    }
}

if (!_is_can_use)
    can_skill_use = false;
