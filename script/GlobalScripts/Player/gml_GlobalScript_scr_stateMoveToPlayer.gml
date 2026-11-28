function scr_stateMoveToPlayer()
{
    if (object_index != o_npc_guard_brynn_arbalester)
    {
        if (!is_life)
        {
            state = "idle";
            scr_update_FSM_NPC();
        }
        
        state = "move_to_player";
    }
}
