if (global.skill_activate)
    exit;

if (global.attack_mode_on)
    exit;

if (global.consoleEnabled)
    exit;

if (alarm[2] != -1)
    exit;

if (!instance_exists(o_player))
    exit;

if (instance_exists(o_db_shackles))
    exit;

if (!ds_list_empty(o_player.lock_items))
    exit;

if (scr_is_cutscene())
    exit;

if (!instance_exists(o_container_parent) && !instance_exists(o_stash_inventory) && !instance_exists(o_trade_inventory) && !instance_exists(o_craftingMenu))
{
    if (!is_allow_actions())
        exit;
}

var _is_block = false;
var _children_is_open = false;

with (o_weapon_slot_parent)
{
    if (is_lock)
        _is_block = true;
    
    with (children)
    {
        if (is_open)
            _children_is_open = true;
    }
}

if (!_is_block)
{
    var _is_dagger = scr_is_weapon_type_any_hand("dagger");
    
    with (o_db_crowbar)
        event_user(6);
    
    scr_actionsLog("loadout", [scr_actionsLogGetName(5376)]);
    var _turn = true;
    
    if (scr_is_weapon_type_shooting() && instance_exists(o_pass_skill_thrift) && o_pass_skill_thrift.is_open)
    {
        _turn = false;
        
        with (o_weapon_slot_parent)
        {
            with (deactivated_children)
            {
                if (haveAmmunitionSlot)
                    _turn = true;
            }
        }
    }
    
    with (o_weapon_slot_parent)
        event_user(2);
    
    with (o_inv_switch)
        state = !state;
    
    audio_play_sound(choose(snd_change_weapon_1, snd_change_weapon_2), 4, 0);
    scr_weapon_is_change();
    scr_stop_player();
    
    if (_children_is_open)
    {
        with (o_container_quiver)
            event_user(15);
        
        with (o_container_sling_ammo)
            event_user(15);
    }
    
    scr_skill_call_passive(6573, 5376);
    
    if (_turn)
    {
        scr_allturn();
        
        if (!_is_dagger)
        {
            with (o_pass_skill_quick_change)
            {
                duration = 3;
                event_user(3);
            }
        }
    }
    else
    {
        if (!_is_dagger)
        {
            with (o_pass_skill_quick_change)
            {
                duration = 2;
                event_user(3);
            }
        }
        
        with (o_skill)
        {
            last_activated = true;
            event_user(6);
            event_user(7);
            last_activated = false;
        }
        
        with (o_pass_skill_right_on_target)
            event_user(7);
        
        scr_atr_calc(5376);
        
        with (o_character_panel)
            event_user(10);
    }
    
    if (scr_is_weapon_type_shooting())
    {
        with (o_pass_skill_thrift)
            event_user(3);
    }
    
    with (o_inv_slot)
    {
        if (inmouse)
        {
            scr_guiInteractiveEventPerform(id, 1);
            scr_guiInteractiveEventPerform(id, 0);
        }
    }
    
    alarm[0] = 1;
    
    if (!_turn)
    {
        with (o_skill_ico)
            event_user(15);
    }
}
