event_inherited();

with (owner)
{
    if (HP < 1)
    {
        HP = 1;
        
        if (!other.save_counter && !is_cast_spell)
        {
            scr_audio_play_at(choose(1776, 1777, 1778));
            scr_audio_play_at(choose(2011, 2012));
            scr_npc_change_animation(castSprite);
            is_life = true;
            scr_setside(5376);
            audio_stop_sound(idle_sound);
            __dsDebuggerListClear(sound_animation_list);
            idle_sound = scr_audio_play_at(choose(543, 471, 298, 3));
            other.save_counter = movingIsDone ? 3 : 2;
            ai_is_on = false;
            set_default_sprite = false;
            isIdleAnimation = true;
            ds_list_add(lock_attack, true);
            is_cast_spell = true;
        }
    }
}
