event_inherited();
var _in_caravan = scr_caravanFollowerExists("o_npc_darrel_caravan");

if (__is_undefined(_in_caravan) || !_in_caravan)
{
    instance_destroy_enemy_not_execute();
}
else
{
    if (scr_npc_lines_caravan_check_location_nearby("Abbey"))
        can_trade_array = [0, 0, 0, 0];
    else
        can_trade_array = [1, 1, 1, 1];
    
    scr_steam_achivment("Old_Friend");
}

var _is_quest = false;

if (scr_caravanFollowerEventDarrelFodderCheckActive())
{
    if (!scr_caravanFollowerEventDarrelFodderCheckComplete())
        _is_quest = true;
}

scr_npc_set_global_info("is_quest", _is_quest);
