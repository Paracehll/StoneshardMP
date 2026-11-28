function scr_enemy_destruct()
{
    is_delete = true;
    consum_list = __dsDebuggerListDestroy(consum_list);
    pass_skill = __dsDebuggerListDestroy(pass_skill);
    idle_animation = __dsDebuggerListDestroy(idle_animation);
    sound_animation_list = __dsDebuggerListDestroy(sound_animation_list);
    trap_found_list = __dsDebuggerListDestroy(trap_found_list);
    loot_list_meat = __dsDebuggerListDestroy(loot_list_meat);
    loot_list_add = __dsDebuggerListDestroy(loot_list_add);
    data = __dsDebuggerMapDestroy(data);
    buffer_buff_data = __dsDebuggerMapDestroy(buffer_buff_data);
    unitInventory = __dsDebuggerMapDestroy(unitInventory);
    map_skills = __dsDebuggerMapDestroy(map_skills);
    questions_close_map = __dsDebuggerMapDestroy(questions_close_map);
    trail_list = __dsDebuggerListDestroy(trail_list);
    skill_sets_map = __dsDebuggerMapDestroy(skill_sets_map);
    audio_emitter_free(sound_emitter);
}
