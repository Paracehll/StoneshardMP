event_inherited();
var _in_caravan = scr_caravanFollowerExists("o_npc_alda_caravan");
scr_npc_set_global_info("is_quest", false);

if (scr_caravanFollowerEventAldaHuntCheckActive())
{
    if (!scr_caravanFollowerEventAldaHuntCheckComplete())
        scr_npc_set_global_info("is_quest", true);
}
else if (scr_caravanFollowerPerksGetValue("Reconnaisance", "is_activated"))
{
    if (scr_caravanFollowerPerksGetValue("Reconnaisance", "exploring_time") > 0)
        scr_npc_set_global_info("is_quest", true);
}

if (__is_undefined(_in_caravan) || !_in_caravan)
    instance_destroy_enemy_not_execute();
else
    scr_steam_achivment("The_Hunt_Begins");
