function scr_caravanFollowerMasterMarch()
{
    var _price = scr_caravanFollowerPerksGetPrice(math_round(50 + (50 * scr_caravanFollowerNumber()) + (5 * scr_caravanUpgradeCount())), "o_npc_darrel_caravan");
    scr_gold_write_off(_price);
    
    with (o_db_caravan_cd)
        instance_destroy();
    
    ds_map_set(global.caravanDataMap, "movementCooldown", 0);
    scr_caravanFollowerPerksSetValue("Forced_March", "perk_kd", 3);
    scr_caravanFollowerPerksSetValue("Forced_March", "is_activated", true);
    scr_characterStatsUpdateAdd("marchDarrel", 1);
}

function scr_caravanFollowerMasterMarchCooldownExists()
{
    var _price = scr_caravanFollowerPerksGetPrice(math_round(50 + (50 * scr_caravanFollowerNumber()) + (5 * scr_caravanUpgradeCount())), "o_npc_darrel_caravan");
    scr_dialogue_set_text_variable("masterMarch00", "price", _price);
    scr_dialogue_set_text_variable("masterMarch01a_pc", "price", _price);
    
    if (scr_caravanFollowerPerksGetValue("Forced_March", "perk_kd") || !scr_caravanCooldownExists(false))
        return true;
    
    return false;
}
