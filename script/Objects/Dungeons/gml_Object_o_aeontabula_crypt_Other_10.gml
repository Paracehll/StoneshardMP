scr_inventory_add_item(556, 4748);
scr_allturn();

with (o_inv_aeon_tabula)
{
    scr_actionsLogItem("playerPickupItems", [scr_actionsLogGetName(5376)], scr_actionsLogGetItemColorTag(scr_loot_color(id)), scr_loot_name(id));
    break;
}

if (scr_quest_get_progress("BlackTablet", "BlackTablet_PickTablet") == 0)
{
    scr_quest_set_progress("BlackTablet", "BlackTablet_PickTablet", 1);
    scr_quest_set_progress("BlackTablet", "BlackTablet_ReturnLowcreyFinal", 0);
}
else
{
    scr_dialogue_complete("__blacktablet_relicobtained_flag", true);
    scr_npc_lines_black_tablet_start_timer();
}

if (scr_npc_lines_black_tablet_is_ritual_complete() || scr_npc_lines_black_tablet_is_ritual_failed())
    scr_dialogue_complete("__blacktablet_pickedrelicritual_flag", true);

scr_audio_play_at(228);
instance_destroy();
