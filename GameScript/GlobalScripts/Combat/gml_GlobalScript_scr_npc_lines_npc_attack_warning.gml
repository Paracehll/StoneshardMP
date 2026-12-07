function scr_npc_lines_npc_attack_warning_is_available()
{
    return true;
}

function scr_npc_lines_npc_attack_warning_is_settlement()
{
    return scr_globaltile_get("Type") == "Settlement";
}

function scr_npc_lines_npc_attack_warning_agro()
{
    with (o_dialogue)
    {
        with (owner)
        {
            attack_count = attack_tolerance;
            scr_npc_attack_crime();
            scr_npc_transition_to_enemy(true);
        }
    }
}
