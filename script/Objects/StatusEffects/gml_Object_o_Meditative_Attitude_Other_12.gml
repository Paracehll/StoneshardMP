event_inherited();
var _is_sleep = false;

with (o_db_crowbar)
    event_user(6);

with (o_player)
{
    ds_list_add(lock_attack, true);
    ds_list_add(lock_skills, true);
    ds_list_add(lock_spells, true);
    ds_list_add(lock_turn, true);
    _is_sleep = scr_instance_exists_in_list(5925);
    
    if (!_is_sleep)
    {
        if (instance_exists(o_pass_skill_lightning_reflexes) && o_pass_skill_lightning_reflexes.is_open)
            other.VSN = 0;
        else
            other.VSN = floor(0.7 * bVSN);
    }
}

if (!_is_sleep)
    scr_actionsLog("restEnter", [scr_actionsLogGetName(5376)]);

event_user(3);
event_user(1);
first_turn = false;
alarm[1] = 1;

if (!_is_sleep)
{
    var _torches_equipped_array = [];
    
    with (o_inv_torches)
    {
        if (equipped)
        {
            if (ds_map_find_value(data, "is_fire") == true)
                array_push(_torches_equipped_array, id);
            
            scr_torch_off(false, false);
        }
        
        if (ds_map_find_value(data, "isAttached"))
            scr_player_torch_sprite_update();
    }
    
    torches_equipped_array = _torches_equipped_array;
    scr_atr_calc(5376);
    
    with (o_fogrender)
        event_user(2);
}
