var _ts = scr_npc_get_global_info("bt_failure_dialog_time");

if (_ts >= 0)
{
    if (_ts > scr_timeGetTimestamp())
    {
        dialog_id = "crossroad_chapel_lowcrey_fail";
        can_start_quest_dialogue = false;
    }
    else
    {
        scr_npc_delete_global_info("bt_failure_dialog_time");
    }
}

if (scr_quest_get_progress("questManticore", "questManticore_KillManticore"))
    scr_npc_set_global_info("npc_place", "tavern");

var _place = scr_npc_get_global_info("npc_place");

if (!is_string(_place))
{
    scr_npc_set_global_info("npc_place", "tavern");
    
    if (place != "tavern")
        scr_npc_set_global_info("is_quest", true);
}
else if (place != _place)
{
    scr_npc_set_global_info("is_quest", true);
}
else
{
    scr_npc_set_global_info("is_quest", false);
}

if (_place == "street" || place == "street")
{
    can_trade_array = [0, 0, 0, 0];
    
    if (instance_exists(quest_manticore_enchanter_wait_target) && _place == "street" && state == "transition")
    {
        scr_invis_disable_npc(true, -4, quest_manticore_enchanter_wait_target);
        waiting_player_time = 2;
    }
}

event_inherited();
