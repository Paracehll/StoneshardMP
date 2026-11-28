event_inherited();
image_index = image_number - 1;
image_speed = 0;
is_life = true;
scr_animation_blocker_delete();

switch (animation_state)
{
    case "aIdle":
        if (spr != default_sprite)
        {
            __dsDebuggerListClear(sound_animation_list);
            ds_list_add(sound_animation_list, 502);
            audio_stop_sound(idle_sound);
        }
        
        spr = default_sprite;
        sprite_index = spr;
        is_life = false;
        image_speed = 1;
        image_index = 0;
        scr_disable_lt();
        break;
    
    case "constrict_start":
        __dsDebuggerListClear(sound_animation_list);
        ds_list_add(sound_animation_list, 2554);
        audio_stop_sound(idle_sound);
        scr_skill_set_animation(1904, "constrict_loop", 0);
        break;
    
    case "constrict_loop":
        scr_skill_set_animation(1904, "constrict_loop", 0);
        image_index = 0;
        image_speed = 1;
        is_life = false;
        break;
    
    case "constrict":
        if (!instance_exists(o_onUnitEffectConstricted))
        {
            scr_skill_set_animation(5009, "aIdle");
            scr_audio_play_at(1807);
        }
        else
        {
            scr_skill_set_animation(1904, "constrict", 0);
        }
        
        break;
}

if (!audio_is_playing(idle_sound) && audio_emitter_exists(sound_emitter))
{
    var _snd = scr_random_snd_list(sound_animation_list);
    
    if (_snd != -4)
        idle_sound = audio_play_sound_on(sound_emitter, _snd, 1, 4);
}
