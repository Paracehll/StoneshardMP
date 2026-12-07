event_inherited();

if (room == r_FenceHideout1floor || room == r_FenceHideout2basement)
{
    scr_dialogue_set_first_talk(true, "npc_bandit_fence");
    scr_dialogue_complete("banditFenceHideout00_pc", true);
}
