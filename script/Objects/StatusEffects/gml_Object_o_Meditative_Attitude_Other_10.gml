event_inherited();
var _is_sleep = false;
first_turn = true;
__dsDebuggerMapClear(data);

with (o_player)
{
    _is_sleep = scr_instance_exists_in_list(5925);
    ds_list_delete(lock_attack, 0);
    ds_list_delete(lock_skills, 0);
    ds_list_delete(lock_spells, 0);
    ds_list_delete(lock_turn, 0);
}

if (!_is_sleep)
{
    scr_actionsLog("restExit", [scr_actionsLogGetName(5376)]);
    var _length = array_length(torches_equipped_array);
    
    for (var i = 0; i < _length; i++)
    {
        with (torches_equipped_array[i])
            scr_torch_on(false, false);
    }
    
    with (o_inv_lanterns)
    {
        if (ds_map_find_value(data, "isAttached"))
        {
            scr_player_torch_sprite_update();
            break;
        }
    }
    
    with (o_skill_ico)
        event_user(15);
    
    scr_light_grid_turn_update();
    scr_atr_calc(5376);
    
    with (o_fogrender)
        event_user(2);
}
