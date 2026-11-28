event_inherited();

if (instance_exists(move_target))
{
    if (sprite_index == move_target.check_sprite)
        scr_npc_animation_sound(move_target.work_sound_list);
}
