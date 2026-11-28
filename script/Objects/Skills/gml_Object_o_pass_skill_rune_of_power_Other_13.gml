event_inherited();
var _boulder = other.id;

if (is_open && instance_exists(owner))
{
    scr_damage_init();
    var _enemy_array = array_create(0);
    
    with (o_unit)
    {
        if (scr_tile_distance(id, _boulder) <= 1)
            array_push(_enemy_array, id);
    }
    
    var _runic_power = scr_instance_exists_in_list(6097, owner.buffs);
    
    if (_runic_power)
    {
        Arcane_Damage = (owner.HP * 3 * _runic_power.stage) / 100;
        var _size = array_length(_enemy_array);
        
        for (var i = 0; i < _size; i++)
        {
            target = _enemy_array[i];
            scr_damage_with_calc(target, true, 0, id, true);
        }
    }
}
