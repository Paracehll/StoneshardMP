function scr_npc_lines_trapper_check_dirwin()
{
    return scr_player_check_name("Dirwin") && !scr_dialogue_complete("BranDirwinHello") && scr_npc_lines_trapper_check_rooms();
}

function scr_npc_lines_trapper_check_rooms()
{
    return room == r_Mannshire || room == r_Osbrook;
}

function scr_npc_lines_trapper_choose_howlong()
{
    if (room == r_Mannshire)
        return 1;
    else
        return 0;
}

function scr_npc_lines_trapper_choose_secret()
{
    if (scr_player_check_name("Dirwin"))
        return 1;
    else
        return 0;
}

function scr_npc_lines_trapper_fight()
{
    with (owner)
    {
        scr_npc_transition_to_enemy();
        scr_stateAttackAbs(true);
    }
}

function scr_npc_lines_trapper_rumor_open()
{
    with (o_npc_trapperA)
    {
        rumor_id = scr_rumors_choose("HuntersCabin", 100, true);
        
        if (!__is_undefined(rumor_id))
            scr_rumors_open(id);
    }
    
    return false;
}
