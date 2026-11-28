event_inherited();

if (instance_exists(target) && scr_instance_exists_in_list(6043, target.buffs))
{
    var _regen_value = damage;
    
    with (owner)
    {
        var _array = scr_enemy_find_ally_target(true, false);
        var _length = array_length(_array);
        
        for (var i = 0; i < _length; i++)
        {
            with (_array[i])
                scr_restore_hp(id, _regen_value);
        }
    }
}
