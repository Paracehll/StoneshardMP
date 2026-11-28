event_inherited();

with (target)
{
    audio_stop_sound(idle_sound);
    
    if (object_is(object_index, 3805))
        __dsDebuggerListClear(sound_animation_list);
    
    idle_sound = scr_audio_play_at(choose(2240, 586, 485, 402));
    scr_npc_change_animation(sprite_get_index(sprite_get_name(default_sprite) + "_pray"), 1, image_xscale);
    Knockback_Immunity = true;
}
