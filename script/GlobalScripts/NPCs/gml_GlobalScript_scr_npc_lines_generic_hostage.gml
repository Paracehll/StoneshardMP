function scr_npc_lines_generic_hostage_reset_lines()
{
    scr_dialogue_check_uncomplete_all("npc_prisoner_teleport");
    scr_dialogue_check_uncomplete_all("npc_contract_prisoner");
    scr_dialogue_check_uncomplete_all("npc_contract_prisoner_surface");
    scr_dialogue_check_uncomplete_all("npc_generic_hostage_release");
}

function scr_npc_lines_generic_hostage_escort_follow_start()
{
    with (o_NPC)
    {
        substate = "following";
        scr_npc_set_global_info("hostage_substate", substate);
    }
}

function scr_npc_lines_generic_hostage_escort_follow_stop()
{
    with (o_NPC)
    {
        substate = "waiting";
        scr_npc_set_global_info("hostage_substate", substate);
    }
}

function scr_npc_lines_generic_hostage_save_npc_notify()
{
    if (!instance_exists(o_dialogue))
        exit;
    
    with (o_dialogue.owner)
        scr_notify("Save_NPC_Surface");
}
