event_inherited();

if (attack_result != "miss" && !owner.is_cast_spell)
{
    save_counter++;
    
    if (save_counter == 3)
    {
        with (owner)
        {
            scr_audio_play_at(choose(1776, 1777, 1778));
            scr_audio_play_at(choose(2011, 2012));
            scr_npc_change_animation(castSprite);
            audio_stop_sound(idle_sound);
            __dsDebuggerListClear(sound_animation_list);
            idle_sound = scr_audio_play_at(choose(543, 471, 298, 3));
            scr_setside(5376);
            is_life = true;
            other.save_counter = 3;
            ai_is_on = false;
            set_default_sprite = false;
            isIdleAnimation = true;
            ds_list_add(lock_attack, true);
            is_cast_spell = true;
        }
    }
}
