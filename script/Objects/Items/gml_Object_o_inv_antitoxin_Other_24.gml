event_inherited();
audio_play_sound(snd_gui_drink_potion, 3, 0);

var _duration_dec = function(arg0)
{
    with (arg0)
    {
        if (is_player(target))
        {
            var _dur = math_round(duration / 2);
            duration -= _dur;
            
            if (duration <= 0)
                instance_destroy();
        }
    }
};

_duration_dec(5956);
_duration_dec(602);
scr_effect_create(2314, 60);
