event_inherited();

if (instance_exists(owner))
{
    var _hp_res = damage;
    var _ally_array;
    
    with (owner)
        _ally_array = scr_enemy_find_ally_target(true, false);
    
    var _name = scr_actionsLogGetName(id);
    
    for (var i = 0; i < array_length(_ally_array); i++)
    {
        with (_ally_array[i])
            scr_restore_hp(id, _hp_res, _name);
    }
}
