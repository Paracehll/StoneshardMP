event_inherited();
var _in_caravan = scr_caravanFollowerExists("o_npc_leif_caravan");
scr_npc_set_global_info("is_quest", false);

if (scr_caravanFollowerEventLeifGambleCheckActive())
{
    if (!scr_caravanFollowerEventLeifGambleCheckComplete())
        scr_npc_set_global_info("is_quest", true);
}
else if (scr_caravanFollowerPerksGetValue("Foray", "is_activated"))
{
    if (scr_caravanFollowerPerksGetValue("Foray", "exploring_time") > 0)
        scr_npc_set_global_info("is_quest", true);
}

if (__is_undefined(_in_caravan) || !_in_caravan)
    instance_destroy_enemy_not_execute();
else
    scr_steam_achivment("Farewell_to_Arms");

scr_caravanFollowerEventLeifGiftTradeCheck(false, true);
