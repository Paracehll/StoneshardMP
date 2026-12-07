event_inherited();

if (is_open && instance_exists(owner))
{
    var _runic_power = scr_instance_exists_in_list(6097, owner.buffs);
    var _mp_lost = 0;
    
    if (instance_exists(_runic_power))
        _mp_lost = 3 * _runic_power.stage;
    
    var _mp = 0;
    var _enemy_array = [];
    
    with (o_db_stone)
        array_push(_enemy_array, target);
    
    with (o_unit)
    {
        if (other.owner == id)
            continue;
        
        var _is_nearest_stone = -4;
        var _size = array_length(_enemy_array);
        
        if (_size > 0)
        {
            for (var i = 0; i < _size; i++)
            {
                if (scr_tile_distance(_enemy_array[i], id) <= 1)
                {
                    _is_nearest_stone = true;
                    break;
                }
            }
        }
        
        var _boulder = instance_nearest(x, y, o_runic_boulder);
        
        if ((_boulder && scr_tile_distance(id, _boulder) <= 1 && _boulder.owner != id) || _is_nearest_stone)
        {
            var _mp_lost_real = (_mp_lost * max_mp) / 100;
            _mp += _mp_lost_real;
            scr_restore_mp(id, -_mp_lost_real);
            
            if (!is_player())
            {
                _size = array_length(skill_id_name);
                
                for (var i = 0; i < _size; i++)
                {
                    var _skill = skill_id_name[i];
                    scr_skill_change_KD_enemy(_skill, 1, true);
                }
            }
            else
            {
                scr_skill_change_KD(6423, 1, true);
            }
        }
    }
    
    if (_mp > 0)
    {
        with (owner)
            scr_restore_mp(id, _mp, scr_actionsLogGetName(other.id));
    }
}
