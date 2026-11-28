event_inherited();

if (instance_exists(move_target) && move_target.check_sound_repeat && state == "work")
    scr_npc_animation_sound(move_target.work_sound_list);
