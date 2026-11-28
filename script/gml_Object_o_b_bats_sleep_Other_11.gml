event_inherited();
var _state = (damage > 0) ? "fly_away" : "fly_return";

with (target)
{
    audio_stop_sound(idle_sound);
    
    if (animation_state == "sleep")
    {
        other.stage--;
        scr_skill_set_animation(11774, _state, true);
        scr_audio_play_at(390);
        scr_noise_source_produce(14);
        
        if (_state == "fly_return")
        {
            ai_is_on = true;
            scr_stateAttack();
            ai_is_on = false;
        }
    }
}
