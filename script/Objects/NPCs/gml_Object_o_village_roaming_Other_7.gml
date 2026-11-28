if (sprite_index == __asset_get_index(sprite_get_name(idle_spr) + "_idle"))
{
    var _state = state;
    state = "idle";
    scr_update_FSM_NPC();
    state = _state;
}
else if (instance_exists(move_target) && image_speed > 0 && !move_target.loop_sound)
{
    scr_npc_animation_sound(move_target.work_sound_list);
}
