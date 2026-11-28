if (!scr_dialogue_complete("introVenemist00") || (venemist_is_waiting_for_situation_end && room != r_DocksTavern01floor))
{
    scr_npc_set_global_info("is_quest", true);
}
else if (room == r_DocksTavern01floor)
{
    var _village = scr_glmap_getLocation("RottenWillow");
    var _willow_situation = scr_globaltile_situation_exists("occultConsilium", _village.x, _village.y);
    var _removed_from_tavern = scr_npc_get_global_info("is_removed_from_tavern") || scr_dialogue_complete("rewardVenemist02");
    
    if (_willow_situation || _removed_from_tavern)
        scr_npc_set_global_info("is_quest", true);
    else
        scr_npc_set_global_info("is_quest", false);
}
else
{
    scr_npc_set_global_info("is_quest", false);
}

event_inherited();
