if (!is_execute && instance_exists(owner))
{
    is_execute = true;
    var _id = id;
    var _owner = owner.id;
    var _is_player_owner = is_player(owner);
    var _enemy_count = 0;
    
    with (o_unit)
    {
        if (id != _owner)
        {
            if ((visible && _is_player_owner) || (!_is_player_owner && scr_enemy_vision_check(id, _owner)))
            {
                var _resonance = scr_instance_exists_in_list(4934);
                var _impulse = scr_instance_exists_in_list(9587);
                
                if (_resonance || _impulse)
                {
                    with (instance_create_depth(x, y, 0, o_short_circuit))
                    {
                        damage = _id.damage;
                        owner = _id.owner;
                        name = _id.name;
                        target = other.id;
                        is_crit = _id.is_crit;
                        scr_set_lt();
                        _enemy_count++;
                    }
                }
            }
        }
    }
    
    with (o_short_circuit)
        enemy_count = _enemy_count;
}
