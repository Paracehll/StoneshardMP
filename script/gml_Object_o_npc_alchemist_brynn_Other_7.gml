event_inherited();

if (sprite_index == s_npc_Alchemist_work01)
{
    state = "idle";
    scr_update_FSM_NPC();
    state = "work";
    do_animation_herbalist();
}
