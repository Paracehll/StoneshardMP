event_inherited();

if (scr_npc_get_global_info("is_quest"))
{
    scr_dialogue_set_first_talk(false, dialog_id);
    can_trade_array = [0, 0, 0, 0];
}
