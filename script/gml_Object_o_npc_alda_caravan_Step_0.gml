event_inherited();

if (instance_exists(move_target) && move_target.check_sound_repeat && state == "work")
    scr_npc_animation_sound(move_target.work_sound_list);

if (tradeLoopToEndAnimation && !instance_exists(o_reward_container))
{
    scr_npc_change_animation(16331);
    tradeLoopToEndAnimation = false;
}
