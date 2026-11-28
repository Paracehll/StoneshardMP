if (sprite_index == s_npc_stableman_idle)
{
    state = "idle";
    scr_update_FSM_NPC();
    state = "work";
}
else if (instance_exists(move_target))
{
    scr_npc_animation_sound(move_target.work_sound_list);
}
