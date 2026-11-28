if (sprite_index == s_npc_herbalist_idle)
{
    state = "idle";
    scr_update_FSM_NPC();
    state = "work";
}
else if (sprite_index == s_npc_herbalist_work2 && instance_exists(move_target))
{
    scr_npc_animation_sound(move_target.work_sound_list);
}
