event_inherited();
var _count = 0;
var _owner = owner;
var _max_count = 6;

with (o_p_fire)
{
    if (scr_tile_distance(id, _owner) <= _owner.VSN)
    {
        _count++;
        
        if (_count >= _max_count)
            break;
    }
}

if (_count < _max_count)
{
    with (o_unit)
    {
        if (scr_instance_exists_in_list(5912) && scr_enemy_vision_check(id, _owner))
        {
            _count++;
            
            if (_count >= _max_count)
                break;
        }
    }
}

ds_map_replace(data, "Weapon_Damage", 3 * _count);
ds_map_replace(data, "CRT", 3 * _count);
